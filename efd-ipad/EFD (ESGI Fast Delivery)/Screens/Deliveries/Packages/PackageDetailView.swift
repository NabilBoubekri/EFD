//
//  PackageDetailView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//

import SwiftUI

struct PackageDetailView: View {

    let package: Package
    
    @State private var selectedStatus: PackageStatus
    @Environment(\.dismiss) private var dismiss


    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 32) {

                    // 📦 HEADER CARD
                    VStack(spacing: 20) {

                        // Icône encadrée
                        ZStack {
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.white.opacity(0.04))
                                .shadow(color: .black.opacity(0.6), radius: 20, x: 0, y: 10)

                            Image(systemName: "shippingbox")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .foregroundColor(.blue)
                        }
                        .frame(width: 160, height: 160)

                        Text(package.trackingId)
                            .font(.largeTitle.bold())
                            .foregroundColor(.white)

                        statusBadge
                    }

                    // ℹ️ INFOS CARD
                    infoCard {
                        infoRow("Statut", package.status.label)

                        if let address = package.deliveryAddress {
                            infoRow(
                                "Adresse",
                                "\(address.street)\n\(address.postalCode) \(address.city)"
                            )
                        }

                        if let tour = package.tourStop?.tour {
                            infoRow(
                                "Tournée",
                                "\(tour.id.prefix(8)) • \(tour.status)"
                            )
                        }
                        
                        infoRow("Poids", package.weight ?? "N/A")
                    }

                    // 📸 PROOF CARD
                    proofCard()

                    // ✏️ ACTIONS
                    HStack(spacing: 16) {
                        actionButton("Enregistrer", icon: "pencil")
                        actionButton("Marquer livré", icon: "checkmark.seal")
                        actionButton("Supprimer", icon: "trash", destructive: true)
                    }
                    EmptyMap()
                        .frame(height: 200)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                        )
                }
                .padding(40)
            }
        }
        .navigationTitle("Détail du colis")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Components

    private var statusBadge: some View {
        Text(package.status.label)
            .font(.caption.bold())
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(badgeColor.opacity(0.25))
            .foregroundColor(badgeColor)
            .cornerRadius(12)
    }

    private func infoCard(@ViewBuilder content: () -> some View) -> some View {
        VStack(spacing: 16, content: content)
            .padding(24)
            .frame(maxWidth: .infinity)
            .background(Color.white.opacity(0.05))
            .cornerRadius(20)
    }

    private func proofCard() -> some View {
        VStack(spacing: 16) {

            Text("Preuve de livraison")
                .font(.headline)
                .foregroundColor(.white)

            // Pas encore de preuve → message pro
            VStack(spacing: 8) {
                Image(systemName: "photo.on.rectangle")
                    .font(.system(size: 40))
                    .foregroundColor(.gray)

                Text("Aucune preuve de livraison disponible")
                    .foregroundColor(.gray)
                    .font(.subheadline)

                Text("La preuve sera ajoutée une fois le colis livré.")
                    .foregroundColor(.gray.opacity(0.7))
                    .font(.caption)
            }
            .padding(.vertical, 16)

        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.05))
        .cornerRadius(20)
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        VStack(spacing: 6) {
            Text(title.uppercased())
                .font(.caption)
                .foregroundColor(.gray)

            Text(value)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
        }
    }

    private func actionButton(
        _ title: String,
        icon: String,
        destructive: Bool = false
    ) -> some View {
        Button {} label: {
            Label(title, systemImage: icon)
                .font(.subheadline.bold())
                .foregroundColor(destructive ? .red : .white)
                .padding(.horizontal, 22)
                .padding(.vertical, 14)
                .background(Color.white.opacity(0.08))
                .cornerRadius(16)
        }
        .buttonStyle(.plain)
    }

    private var badgeColor: Color {
        switch package.status {
        case .pending: return .gray
        case .outForDelivery: return .blue
        case .delivered: return .green
        case .cancelled: return .red
        case .assigned:return .pink
        case .created:return .purple
            
        }
    }
}


#Preview {
    PackageDetailView(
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
                lat: nil,
                lng: nil
            ),
            tourStop: nil
        )
    )
    .preferredColorScheme(.dark)
}
