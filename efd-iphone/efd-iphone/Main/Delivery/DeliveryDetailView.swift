//
//  DeliveryDetailView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 07/12/2025.
//


import SwiftUI
import MapKit

struct DeliveryDetailView: View {
    let delivery: Delivery
    
    @State private var region: MKCoordinateRegion
    @State private var showCamera = false
    
    init(delivery: Delivery) {
        self.delivery = delivery
        _region = State(initialValue: MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: delivery.latitude,
                                           longitude: delivery.longitude),
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        ))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                // HEADER
                VStack(alignment: .leading, spacing: 4) {
                    Text("Colis #\(delivery.packageNumber)")
                        .font(.title.bold())
                        .foregroundColor(.white)
                    
                    Text(delivery.customerName)
                        .foregroundColor(.gray)
                        .font(.headline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                
                // STATUS CARD
                VStack(alignment: .trailing, ) {
                    Text("Statut du colis")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    HStack(spacing: 8) {
                        Image(systemName: delivery.status.icon)
                            .foregroundColor(delivery.status.color)
                        
                        Text(delivery.status.rawValue)
                            .foregroundColor(delivery.status.color)
                            .fontWeight(.medium)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(delivery.status.color.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding()
                .background(Color(.systemGray5).opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                
                // MAP CARD
                VStack(spacing: 0) {
                    Map(coordinateRegion: $region)
                        .frame(height: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Adresse de livraison")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Text("\(delivery.address)")
                            .foregroundColor(.gray)
                        Text("\(delivery.postalCode) \(delivery.city)")
                            .foregroundColor(.gray)
                        
                        Button {
                            openMaps()
                        } label: {
                            Label("Ouvrir dans Maps", systemImage: "location.fill")
                                .foregroundColor(.white)
                        }
                        .padding(.top, 6)
                    }
                    .padding()
                }
                .background(Color(.systemGray5).opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)
                
                
               
                
                
                // QR SCAN CARD
                VStack(alignment: .leading, spacing: 12) {
                    Text("Scanner le colis")
                        .font(.headline)
                        .foregroundColor(.white)

                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(.systemGray5).opacity(0.15))
                            .frame(height: 200)

                        VStack(spacing: 12) {
                            Image(systemName: "qrcode.viewfinder")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(.white)

                            Text("Scanner le QR code du colis")
                                .foregroundColor(.gray)
                                .font(.subheadline)
                        }
                    }
                    .onTapGesture {
                        showCamera = true
                    }

                    Button {
                        showCamera = true
                    } label: {
                        Text("Scanner le QR code")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.85))
                            .foregroundColor(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding()
                .background(Color(.systemGray5).opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)

                
                // VALIDATE BUTTON
                Button(action: validateDelivery) {
                    Text("Valider la livraison")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green.opacity(0.8))
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding(.horizontal)
                
                Spacer(minLength: 60)
            }
            .padding(.top)
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Détails du colis")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showCamera) {
            QRScanView()
        }

    }
}



// Open Apple Maps
extension DeliveryDetailView {
    func openMaps() {
        let coord = CLLocationCoordinate2D(latitude: delivery.latitude, longitude: delivery.longitude)
        let placemark = MKPlacemark(coordinate: coord)
        let mapItem = MKMapItem(placemark: placemark)
        mapItem.name = "Destination du colis"
        mapItem.openInMaps()
    }

    func validateDelivery() {
        // TODO: GPS check -200m
        // TODO: API POST /delivery/{id}/validate
        print("Livraison validée !")
    }
}

// MARK: - PREVIEW

#Preview {
    let sample = Delivery(
        packageNumber: "COL-2024-TEST",
        customerName: "Jean Dupont",
        address: "10 Rue de la Paix",
        city: "Paris",
        postalCode: "75002",
        latitude: 48.8686,
        longitude: 2.3310,
        scheduledDate: Date().addingTimeInterval(3600),
        status: .inProgress,
        estimatedDuration: 1800,
        priority: .high
    )
    
    return NavigationView {
        DeliveryDetailView(delivery: sample)
    }
}

