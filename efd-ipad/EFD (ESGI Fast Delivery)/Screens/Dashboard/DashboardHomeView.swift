//
//  DashboardHomeView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

struct DashboardHomeView: View {

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 32) {

                VStack(alignment: .leading, spacing: 4) {
                    Text("Dashboard")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    Text("Overview & quick actions")
                        .foregroundColor(.gray)
                }

                HStack(spacing: 32) {

                    VStack(spacing: 24) {
                        statCard("Deliveries", "128", "Today")
                        statCard("Couriers", "12", "Active")
                        statCard("Routes", "5", "In progress")
                    }
                    .frame(maxWidth: 360)

                    Spacer()

                    Image("image_deliveries_dashboard")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 420)
                        .opacity(0.9)
                }

                Spacer()
            }
            .padding(40)
        }
    }

    private func statCard(_ title: String, _ value: String, _ subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).foregroundColor(.white)
            Text(value).font(.largeTitle.bold()).foregroundColor(.white)
            Text(subtitle).foregroundColor(.gray)
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
    }
}
