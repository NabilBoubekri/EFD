//
//  AdminMapTourView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import SwiftUI
import MapKit

import SwiftUI
import MapKit
import CoreLocation

struct AdminMapTourView: View {
    let tour: TourDTO

    @State private var position: MapCameraPosition = .automatic

    // stopId -> coord
    @State private var stopCoords: [String: CLLocationCoordinate2D] = [:]

    var body: some View {
        Map(position: $position) {

            ForEach(tour.stops) { stop in
                if let coord = stopCoords[stop.id] {
                    Annotation(annotationTitle(for: stop), coordinate: coord) {
                        Image(systemName: annotationSymbol(for: stop))
                            .font(.title2)
                            .padding(8)
                            .background(Color.black.opacity(0.7))
                            .clipShape(Circle())
                    }
                }
            }

            // Pin livreur estimé (dernier stop livré)
            if let courier = courierEstimatedCoordinate {
                Annotation("Livreur (estimé)", coordinate: courier) {
                    Image(systemName: "person.circle.fill")
                        .font(.title)
                        .padding(8)
                        .background(Color.blue.opacity(0.85))
                        .clipShape(Circle())
                }
            }
        }
        .onAppear {
            Task { await resolveAllStopsCoordinates() }
        }
        .overlay(alignment: .topLeading) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Tour #\(tour.id.prefix(8))").font(.headline)
                Text("Livreur: \(tour.courier?.email ?? "Non assigné")")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(10)
            .background(.thinMaterial)
            .cornerRadius(12)
            .padding()
        }
    }

    // MARK: - Geocoding

    private func resolveAllStopsCoordinates() async {
        for stop in tour.stops {
            if stopCoords[stop.id] != nil { continue }

            let addr = stop.package.deliveryAddress.geocodeKey

            if let cached = GeocodingService.shared.cachedCoordinate(for: addr) {
                stopCoords[stop.id] = cached
                continue
            }

            if let coord = await GeocodingService.shared.geocode(addressString: addr) {
                stopCoords[stop.id] = coord
            }

            try? await Task.sleep(nanoseconds: 150_000_000) // 0.15s
        }

        if let center = courierEstimatedCoordinate ?? stopCoords.values.first {
            position = .camera(MapCamera(centerCoordinate: center, distance: 12000))
        }
    }

    // MARK: - Courier estimated position

    private var courierEstimatedCoordinate: CLLocationCoordinate2D? {
        // dernier stop livré
        let deliveredStops = tour.stops.filter { $0.completedAt != nil || $0.proof != nil }
        let last = deliveredStops.max(by: {
            ($0.completedAt ?? $0.proof?.takenAt ?? .distantPast) <
            ($1.completedAt ?? $1.proof?.takenAt ?? .distantPast)
        })

        if let last {
            // priorité au stop coord (déjà geocodé)
            if let c = stopCoords[last.id] { return c }
        }

        // fallback : premier stop
        if let first = tour.stops.sorted(by: { $0.sequence < $1.sequence }).first,
           let c = stopCoords[first.id] {
            return c
        }

        return nil
    }

    // MARK: - Helpers

    private func annotationTitle(for stop: TourStopDTO) -> String {
        let delivered = stop.completedAt != nil || stop.proof != nil
        return "\(delivered ? "Livré" : "À livrer") • \(stop.package.trackingId)"
    }

    private func annotationSymbol(for stop: TourStopDTO) -> String {
        let delivered = stop.completedAt != nil || stop.proof != nil
        return delivered ? "checkmark.seal.fill" : "shippingbox.fill"
    }
}
