//
//  DashboardView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import SwiftUI

struct DashboardView: View {

    @State private var deliveries: [Delivery] = []
    @State private var selectedStatus: DeliveryStatus?

    @ObservedObject var auth: AuthViewModel
    @ObservedObject private var lang = LanguageManager.shared

    private var filteredDeliveries: [Delivery] {
        guard let status = selectedStatus else { return deliveries }
        return deliveries.filter { $0.status == status }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    header
                    statsSection
                    filtersSection
                    deliveriesSection
                }
                .padding(.vertical)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("Dashboard")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        loadPackages()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .onAppear {
            loadPackages()
        }
    }
}

    
    // Style pour les boutons de filtre
struct FilterButtonStyle: ButtonStyle {
    let isActive: Bool
    var color: Color = .black

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.caption)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(isActive ? color : Color(.systemGray6))
            .foregroundColor(isActive ? .white : .gray)
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(color.opacity(0.3), lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
    }
}

private extension DashboardView {

    var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Bonjour")
                .foregroundColor(.gray)

            Text(auth.userEmail)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(auth.userRole.uppercased())
                .font(.caption)
                .foregroundColor(.gray)

            Text(Date().formatted(date: .long, time: .omitted))
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal)
    }
    
    
    var statsSection: some View {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {

                StatsCardView(
                    title: "Total",
                    value: "\(deliveries.count)",
                    subtitle: "colis",
                    icon: "shippingbox",
                    color: .gray
                )

                StatsCardView(
                    title: "Livrés",
                    value: "\(deliveries.filter { $0.status == .delivered }.count)",
                    subtitle: "aujourd’hui",
                    icon: "checkmark.circle",
                    color: .green
                )

                StatsCardView(
                    title: "En cours",
                    value: "\(deliveries.filter { $0.status == .inProgress }.count)",
                    subtitle: "restants",
                    icon: "clock",
                    color: .orange
                )

                StatsCardView(
                    title: "Durée",
                    value: "6h30",
                    subtitle: "estimée",
                    icon: "timer",
                    color: .blue
                )
            }
            .padding(.horizontal)
        }
    
    
    var filtersSection: some View {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {

                    Button("Tous") {
                        selectedStatus = nil
                    }
                    .buttonStyle(FilterButtonStyle(isActive: selectedStatus == nil, color: .gray))

                    ForEach(DeliveryStatus.allCases, id: \.self) { status in
                        Button(status.localizedLabel) {
                            selectedStatus = status
                        }
                        .buttonStyle(
                            FilterButtonStyle(
                                isActive: selectedStatus == status,
                                color: status.color
                            )
                        )
                    }
                }
                .padding(.horizontal)
            }
        }
}

private extension DashboardView {

    var deliveriesSection: some View {
        LazyVStack(spacing: 12) {
            ForEach(filteredDeliveries) { delivery in
                NavigationLink {
                    DeliveryDetailView(delivery: delivery)
                } label: {
                    DeliveryListItemView(delivery: delivery)
                }
                .padding(.horizontal)
            }
        }
    }
}


private extension DashboardView {

    func loadPackages() {
        PackagesAPI.fetchPackages { result in
            self.deliveries = result
        }
    }
}


    
#Preview {
    DashboardView(auth: AuthViewModel.preview)
}

