//
//  DashboardView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 16/12/2025.
//

import SwiftUI
import Combine
import CoreData


struct DashboardView: View {
    
    @ObservedObject var auth: AuthViewModel
    @State private var selection: AdminSection? = .dashboard
    
    var body: some View {
        NavigationSplitView {
            
            List(selection: $selection) {
                
                Label("Dashboard", systemImage: "rectangle.grid.2x2")
                    .tag(AdminSection.dashboard)
                
                Label("Packages", systemImage: "shippingbox")
                    .tag(AdminSection.deliveries)
                
                Label("Livreurs", systemImage: "person.2")
                    .tag(AdminSection.livreurs)
                
                Label("Planning", systemImage: "calendar")
                    .tag(AdminSection.planning)
                
                Label("Tournées", systemImage: "map")
                    .tag(AdminSection.tournee)
                
                Label("Carte", systemImage: "location")
                    .tag(AdminSection.map)
                
                Divider()
                
                Button(role: .destructive) {
                    auth.logout()
                } label: {
                    Label("Logout", systemImage: "arrow.backward.square")
                }
                
            }
            .listStyle(.sidebar)
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .navigationTitle("EFD ADBoard")
            
        } detail: {
            
            Group {
                switch selection {
                case .dashboard:
                    DashboardHomeView()
                case .deliveries:
                    DeliveriesListView()
                case .livreurs:
                    LivreursListView()
                case .planning:
                    PlanningView()
                case .tournee:
                    TourneeListView()
                case .map:
                    AdminMapView()
                case .none:
                    Text("Sélectionnez un module")
                        .foregroundColor(.white)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
            
        }
        .navigationSplitViewStyle(.balanced)
        .background(Color.black)
        .toolbarBackground(Color.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

#Preview {
    DashboardView(auth: AuthViewModel.shared)
        .preferredColorScheme(.dark)
}
