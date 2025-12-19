//
//  PackageCardView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import SwiftUI

struct PackageCardView: View {

    let package: Package

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            // 🔝 Header
            HStack {
                Text(package.trackingId)
                    .font(.headline)
                    .foregroundColor(.white)

                Spacer()

                statusBadge
            }

            Divider()
                .background(Color.white.opacity(0.1))

            // 📍 Adresse
            if let address = package.deliveryAddress {
                VStack(alignment: .leading, spacing: 4) {
                    Text(address.street)
                        .foregroundColor(.white)

                    Text("\(address.postalCode) \(address.city)")
                        .foregroundColor(.gray)
                        .font(.caption)
                }
            }

            // 🚚 Tournée
            if let tour = package.tourStop?.tour {
                Text("Tournée : \(tour.id.prefix(8)) • \(tour.status)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding(20)
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }

    // 🔖 Status badge
    private var statusBadge: some View {
        Text(package.status.label)
            .font(.caption.bold())
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(badgeColor.opacity(0.2))
            .foregroundColor(badgeColor)
            .cornerRadius(12)
    }

    private var badgeColor: Color {
        switch package.status {
        case .pending: return .gray
        case .created: return .purple
        case .outForDelivery: return .blue
        case .delivered: return .green
        case .cancelled: return .red
        case .assigned: return .pink
            
        }
    }
}
#Preview {
    PackageCardView(
        package: Package(
            id: "1",
            trackingId: "COL-2024-002",
            status: .outForDelivery,
            weight: nil,
            clientId: nil,
            createdAt: Date(),
            updatedAt: Date(),
            deliveryAddress: Address(
                id: "addr1",
                street: "45 Avenue des Champs-Élysées",
                city: "Paris",
                postalCode: "75008",
                country: "FR",
                lat: "48.86979",
                lng: "2.30738"
            ),
            tourStop: nil
        )
    )
    .preferredColorScheme(.dark)
    .padding()
    .background(Color.black)
}
