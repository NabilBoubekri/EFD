//
//  ContentView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 25/10/2025.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var auth = AuthViewModel.shared

    var body: some View {
            if auth.isAuthenticated {
                DashboardView()
            } else {
                LoginView()
            }
        }
}

#Preview {
    ContentView()
}
