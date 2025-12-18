//
//  TrackPackageView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI
import MapKit

struct TrackPackageView: View {
    @StateObject private var vm = TrackPackageViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                TextField("Tracking ID", text: $vm.trackingId)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .padding(.horizontal)

                Button {
                    Task { await vm.track() }
                } label: {
                    if vm.isLoading {
                        ProgressView()
                    } else {
                        Text("Suivre mon colis")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)

                if let error = vm.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .padding(.horizontal)
                }

                // MAP
                if vm.hasLocation, let coordinate = vm.packageCoordinate {
                    Map(coordinateRegion: $vm.mapRegion,
                        annotationItems: [AnnotatedLocation(coordinate: coordinate)]) { item in
                        MapAnnotation(coordinate: item.coordinate) {
                            Image(systemName: "shippingbox.fill")
                                .font(.title)
                                .foregroundColor(.blue)
                                .shadow(radius: 3)
                        }
                    }
                    .frame(height: 250)
                    .cornerRadius(12)
                    .padding(.horizontal)
                } else {
                    Rectangle()
                        .fill(Color.gray.opacity(0.1))
                        .overlay(
                            Text("Localisation indisponible")
                                .foregroundColor(.secondary)
                                .font(.footnote)
                        )
                        .frame(height: 250)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }


                if let pkg = vm.package {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tracking : \(pkg.trackingId)")
                            .font(.headline)
                        Text("Statut : \(pkg.status.displayName)")
                            .font(.subheadline)

                        Text("Destination :")
                            .font(.subheadline).bold()
                        Text(pkg.deliveryAddress.street)
                        Text("\(pkg.deliveryAddress.postalCode) \(pkg.deliveryAddress.city)")
                        Text(pkg.deliveryAddress.country)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                }

                Spacer()
            }
            .navigationTitle("Suivre un colis")
        }
    }
}

struct AnnotatedLocation: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}

