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
        VStack(spacing: 16) {
            Text("Dashboard Admin")
                .font(.largeTitle)

            Text("Connecté : \(auth.userEmail)")

            Button("Déconnexion") {
                auth.logout()
            }
        }
    }
}
