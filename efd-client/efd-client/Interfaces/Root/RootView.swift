//
//  RootView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 02/12/2025.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var session: SessionViewModel
    
    var body: some View {
        if session.isRestoring {
            ProgressView("Chargement…")
        } else if session.isAuthenticated {
            MainTabView()
        } else {
            LoginView(session: session)
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            MyPackagesView()
                .tabItem {
                    Label("Mes colis", systemImage: "shippingbox")
                }

            TrackPackageView()
                .tabItem {
                    Label("Traquer un colis", systemImage: "plus.circle")
                }

            AccountView()
                .tabItem {
                    Label("Compte", systemImage: "person.circle")
                }
        }
    }
}
