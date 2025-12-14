//
//  DashboardView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import SwiftUI

struct DashboardView: View {
    @State private var deliveries = MockData.deliveries
    @State private var selectedStatus: DeliveryStatus?
    @StateObject private var auth = AuthViewModel.shared
    @ObservedObject private var lang = LanguageManager.shared

    private var filteredDeliveries: [Delivery] {
        if let status = selectedStatus {
            return deliveries.filter { $0.status == status }
        }
        return deliveries
    }

    private var stats = MockData.todaysStats

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // HEADER
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\("hello".localized), \(auth.userEmail)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("\("role".localized) \(auth.userRole)")
                            .font(.subheadline)
                            .foregroundColor(.gray)

                        Text("\("today".localized), \(Date().formatted(date: .complete, time: .omitted))")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    
                    
                    // CARDS
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        
                        StatsCardView(
                            title: "total".localized,
                            value: "\(stats.total)",
                            subtitle: "deliveries".localized,
                            icon: "shippingbox",
                            color: .gray
                        )
                        
                        StatsCardView(
                            title: "completed".localized,
                            value: "\(stats.completed)",
                            subtitle: "today_small".localized,
                            icon: "checkmark.circle",
                            color: .green
                        )

                        StatsCardView(
                            title: "pending".localized,
                            value: "\(stats.pending)",
                            subtitle: "to_deliver".localized,
                            icon: "clock",
                            color: .orange
                        )

                        StatsCardView(
                            title: "duration".localized,
                            value: "6h30",
                            subtitle: "estimated_total".localized,
                            icon: "timer",
                            color: .blue
                        )
                    }
                    .padding(.horizontal)
                    
                    
                    // FILTRES
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            
                            Button("filter_all".localized) {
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
                    
                    
                    // LISTE
                    LazyVStack(spacing: 12) {
                        ForEach(filteredDeliveries) { delivery in
                            DeliveryListItemView(delivery: delivery)
                                .padding(.horizontal)
                        }
                    }
                    
                    FooterLanguageSwitcher()
                }
                .padding(.vertical)
            }
            .background(Color.black)   // 👈 FOND NOIR SIMPLE
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Text("dashboard_title".localized)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.white)
                    }
                }
            }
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

#Preview {
    DashboardView()
}
