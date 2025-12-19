//
//  GeocodingService.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation
import CoreLocation
import Combine

@MainActor
final class GeocodingService: ObservableObject {
    static let shared = GeocodingService()

    private let geocoder = CLGeocoder()
    private var cache: [String: CLLocationCoordinate2D] = [:]
    private var inFlight: Set<String> = []

    private init() {}

    func cachedCoordinate(for key: String) -> CLLocationCoordinate2D? {
        cache[key]
    }

    func geocode(addressString: String) async -> CLLocationCoordinate2D? {
        let key = addressString.trimmingCharacters(in: .whitespacesAndNewlines)

        if let c = cache[key] { return c }
        if inFlight.contains(key) { return nil } // évite doublons simultanés

        inFlight.insert(key)
        defer { inFlight.remove(key) }

        return await withCheckedContinuation { continuation in
            geocoder.geocodeAddressString(key) { [weak self] placemarks, error in
                if let error {
                    print("Geocode error for '\(key)': \(error.localizedDescription)")
                    continuation.resume(returning: nil)
                    return
                }

                let coord = placemarks?.first?.location?.coordinate
                if let coord, let self {
                    self.cache[key] = coord
                }
                continuation.resume(returning: coord)
            }
        }
    }
}
