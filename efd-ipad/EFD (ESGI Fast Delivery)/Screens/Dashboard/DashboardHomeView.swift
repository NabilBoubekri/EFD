//
//  DashboardHomeView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

import SwiftUI

struct DashboardHomeView: View {
    
    @ObservedObject var deliveries : DeliveriesViewModel
    @ObservedObject var livreurs: UsersViewModel

    var body: some View {

        ZStack {
            Color.black.ignoresSafeArea()


            VStack(alignment: .leading, spacing: 32) {

                // MARK: - Header
                VStack(alignment: .leading, spacing: 6) {
                    Text("Dashboard")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    Text("Overview & quick actions")
                        .foregroundColor(.gray)
                }

                // MARK: - HERO (image + stats)
                ZStack(alignment: .bottomLeading) {

                    // Background image
                    Image("image_deliveries_dashboard")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .opacity(0.9)

                    // Overlay gradient (pour lisibilité)
                    LinearGradient(
                        colors: [
                            Color.black.opacity(0.85),
                            Color.black.opacity(0.2)
                        ],
                        startPoint: .bottom,
                        endPoint: .top
                    )

                    // Stats
                    HStack(spacing: 24) {
                        statCard("Deliveries", "\(deliveries.packages.count)", "Today")
                        statCard("Couriers", "\(livreurs.users.count)", "Active")
                        statCard("Routes", "5", "In progress")
                    }
                    .padding(10)
                }
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .frame(minHeight: 260)

                // MARK: - MAP (bottom, rounded)
                VStack(alignment: .leading, spacing: 12) {

                    Text("Live overview")
                        .font(.headline)
                        .foregroundColor(.white)

                    EmptyMap()
                        .frame(height: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 24))
                        .overlay(
                            RoundedRectangle(cornerRadius: 24)
                                .stroke(Color.white.opacity(0.06))
                        )
                }

                Spacer()
            }
            .padding(40)
        }
    }

    // MARK: - Stat Card
    private func statCard(
        _ title: String,
        _ value: String,
        _ subtitle: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {

            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            Text(value)
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(.white)

            Text(subtitle)
                .font(.caption2)
                .foregroundColor(.gray)
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.black.opacity(0.55))
        )
    }
}


#Preview("Dashboard Full iPad") {
    DashboardView(auth: AuthViewModel.shared)
        .preferredColorScheme(.dark)
}
