//
//  DashboardView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 16/12/2025.
//

import SwiftUI

struct DashboardView: View {

    @ObservedObject var auth: AuthViewModel

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 32) {

                // 🔝 Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Dashboard")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Overview & quick actions")
                            .foregroundColor(.gray)
                            .font(.subheadline)
                    }

                    Spacer()

                    Button("Logout") {
                        auth.logout()
                    }
                    .foregroundColor(.red)
                }

                // 🧱 Main content
                HStack(alignment: .top, spacing: 32) {

                    // 📊 Stats / Actions
                    VStack(spacing: 24) {

                        dashboardCard(
                            title: "Deliveries",
                            value: "128",
                            subtitle: "Today"
                        )

                        dashboardCard(
                            title: "Couriers",
                            value: "12",
                            subtitle: "Active"
                        )

                        dashboardCard(
                            title: "Routes",
                            value: "5",
                            subtitle: "In progress"
                        )
                    }
                    .frame(maxWidth: 360)

                    // 🖼 Illustration (secondary)
                    VStack {
                        Spacer()

                        Image("image_deliveries_dashboard")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 420)
                            .opacity(0.9)

                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                }

                Spacer()
            }
            .padding(40)
        }
    }

    // 🔹 Reusable stat card
    @ViewBuilder
    private func dashboardCard(
        title: String,
        value: String,
        subtitle: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {

            Text(title)
                .font(.headline)
                .foregroundColor(.white)

            Text(value)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(subtitle)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
    }
}
