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
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Bonjour, \(auth.userEmail)")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Rôle : \(auth.userRole)")
                            .font(.subheadline)
                            .foregroundColor(.gray)

                        Text("Aujourd'hui, \(Date().formatted(date: .complete, time: .omitted))")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                    
                    // Cartes de statistiques
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        StatsCardView(
                            title: "TOTAL",
                            value: "\(stats.total)",
                            subtitle: "Livraisons",
                            icon: "shippingbox",
                            color: .gray
                        )
                        
                        StatsCardView(
                            title: "TERMINÉES",
                            value: "\(stats.completed)",
                            subtitle: "Aujourd'hui",
                            icon: "checkmark.circle",
                            color: .green
                        )
                        
                        StatsCardView(
                            title: "EN ATTENTE",
                            value: "\(stats.pending)",
                            subtitle: "À livrer",
                            icon: "clock",
                            color: .orange
                        )
                        
                        StatsCardView(
                            title: "DURÉE",
                            value: "6h30",
                            subtitle: "Estimée totale",
                            icon: "timer",
                            color: .blue
                        )
                    }
                    .padding(.horizontal)
                    
                    // Filtres par statut
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            Button("Tous") {
                                selectedStatus = nil
                            }
                            .buttonStyle(FilterButtonStyle(isActive: selectedStatus == nil))
                            
                            ForEach(DeliveryStatus.allCases, id: \.self) { status in
                                Button(status.rawValue) {
                                    selectedStatus = status
                                }
                                .buttonStyle(FilterButtonStyle(
                                    isActive: selectedStatus == status,
                                    color: status.color
                                ))
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Liste des livraisons
                    LazyVStack(spacing: 12) {
                        ForEach(filteredDeliveries) { delivery in
                            DeliveryListItemView(delivery: delivery)
                                .padding(.horizontal)
                        }
                    }
                }
                .padding(.vertical)
            }
            .background(Color(.systemGray5))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Text("Dashboard")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        // Action refresh
                    }) {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.black)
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
