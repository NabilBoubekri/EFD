//
//  ContentView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Hari SAMINADA on 06/11/2025.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var auth = AuthViewModel.shared

    var body: some View {
        Group {
            if auth.isAuthenticated {
                NavigationView {
                    DashboardView(auth: auth)

                }
            } else {
                
                    LoginView(auth: auth)
                
            }
        }
        .onAppear {
            auth.loadSession()
        }
    }
}

#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}
