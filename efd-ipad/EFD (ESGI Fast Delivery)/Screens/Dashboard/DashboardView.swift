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
    
    @State private var selectedPackage: Package?
    @State private var selectedUser: User?
    
    @StateObject private var deliveries = DeliveriesViewModel()
    @StateObject private var livreurs = UsersViewModel()
    
    // Création livreur et package
    @State private var isCreatingUser = false
    @State private var isCreatingPackage = false
    
    var body: some View {
        NavigationSplitView {
            
            List(selection: $selection) {
                
                Label("Dashboard", systemImage: "rectangle.grid.2x2")
                    .tag(AdminSection.dashboard)
                
                Label("Packages", systemImage: "shippingbox")
                    .tag(AdminSection.deliveries)
                
                Label("Utilisateurs", systemImage: "person.2")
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
                        .foregroundColor(.red)
                }
            }
            .listStyle(.sidebar)
            .navigationTitle("EFD ADBoard")
            
        } detail: {
            NavigationStack {
                Group {
                    switch selection {
                    case .dashboard:
                        DashboardHomeView(deliveries: deliveries, livreurs: livreurs)
                        
                    case .deliveries:
                        if isCreatingPackage {
                            CreatePackageView(isCreating: $isCreatingPackage)
                        } else if let package = selectedPackage {
                            PackageDetailView(package: package)
                        } else {
                            DeliveriesListView(
                                selectedPackage: $selectedPackage,
                                onCreate: { isCreatingPackage = true }
                            )
                        }
                        
                    case .livreurs:
                        if isCreatingUser {
                            CreateUserView(isCreating: $isCreatingUser)
                        } else if let user = selectedUser {
                            UserDetailView(user: user)
                        } else {
                            UsersListView(
                                selectedUser: $selectedUser,
                                onCreate: { isCreatingUser = true }
                            )
                        }
                        
                    case .planning:
                        PlanningView()
                        
                    case .tournee:
                        TourneeListView()
                        
                    case .map:
                        AdminMapView()
                        
                    case .none:
                        DashboardHomeView(deliveries: deliveries, livreurs: livreurs)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.white)
            }
            .onChange(of: selection) { _ in
                selectedPackage = nil
                selectedUser = nil
                isCreatingPackage = false
                isCreatingUser = false
            }
        }
        .navigationSplitViewStyle(.balanced)
        .preferredColorScheme(.dark)
        .task {
            await deliveries.loadPackages()
            await livreurs.loadUsers()
        }
    }
}

#Preview {
    DashboardView(auth: AuthViewModel.shared)
        .preferredColorScheme(.dark)
}
