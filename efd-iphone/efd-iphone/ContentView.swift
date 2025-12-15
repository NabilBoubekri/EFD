//
//  ContentView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 25/10/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var auth = AuthViewModel.shared
    @ObservedObject private var lang = LanguageManager.shared

    var body: some View {
        Group {
            if auth.isAuthenticated {
                NavigationView {
                    DashboardView(auth: AuthViewModel.shared)

                }
            } else {
                NavigationView {
                    LoginView()
                }
            }
        }
        .environment(\.locale, lang.locale)
        .id(lang.appLanguage)               
    }
}

#Preview {
    ContentView()
}
