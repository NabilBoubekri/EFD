//
//  TrackPackageViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI
import Combine
import MapKit

@MainActor
final class TrackPackageViewModel: ObservableObject {
    @Published var trackingId: String = ""
    @Published var package: Package?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    @Published var mapRegion: MKCoordinateRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522),
        span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
    )
    @Published var hasLocation: Bool = false
    @Published var packageCoordinate: CLLocationCoordinate2D?

    private let api: ApiClient
    private let geocoder = CLGeocoder()

    init(api: ApiClient = .shared) {
        self.api = api
    }

    func track() async {
        guard !trackingId.isEmpty else {
            errorMessage = "Veuillez saisir un Tracking ID."
            return
        }

        isLoading = true
        errorMessage = nil
        package = nil
        hasLocation = false
        geocoder.cancelGeocode()

        let endpoint = Endpoint(
            method: .GET,
            path: "/public/packages/track/\(trackingId)",
            requiresAuth: false
        )

        do {
            let result: Package = try await api.request(endpoint)
            self.package = result
            await updateMapForCurrentPackage()
        } catch {
            print("track error:", error)
            errorMessage = "Colis introuvable ou erreur réseau."
        }

        isLoading = false
    }

    private func updateMapForCurrentPackage() async {
        guard let package = package else { return }

        let addressString: String

        switch package.status {
        case .created, .assigned:
            addressString = fullAddress(from: package.pickupAddress)

        case .outForDelivery:
            if let estimated = estimatedCourierAddressString(from: package) {
                addressString = estimated
            } else {
                addressString = fullAddress(from: package.deliveryAddress)
            }

        case .delivered:
            addressString = fullAddress(from: package.deliveryAddress)

        default:
            addressString = fullAddress(from: package.deliveryAddress)
        }

        geocodeAndUpdate(addressString)
    }

    private func estimatedCourierAddressString(from package: Package) -> String? {
        guard
            let tour = package.tourStop?.tour,
            tour.status == .inProgress
        else { return nil }

        let delivered = tour.stops.filter { $0.completedAt != nil }
        if let last = delivered.max(by: { ($0.completedAt ?? .distantPast) < ($1.completedAt ?? .distantPast) }) {
            return fullAddress(from: last.package.deliveryAddress)
        }

        return fullAddress(from: package.pickupAddress)
    }

    private func geocodeAndUpdate(_ addressString: String) {
        geocoder.cancelGeocode()

        geocoder.geocodeAddressString(addressString) { [weak self] placemarks, error in
            guard let self = self else { return }

            if let error = error {
                print("geocoding error:", error)
                self.hasLocation = false
                return
            }

            guard let location = placemarks?.first?.location else {
                self.hasLocation = false
                return
            }

            let coord = location.coordinate
            self.packageCoordinate = coord
            self.mapRegion = MKCoordinateRegion(
                center: coord,
                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            )
            self.hasLocation = true
        }
    }


    private func fullAddress(from address: Address) -> String {
        "\(address.street), \(address.postalCode) \(address.city), \(address.country)"
    }
}
