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
        if session.isAuthenticated {
            //MainTabView()
            //LoginView(session: session)
            ContentView()
        } else {
            LoginView(session: session)
        }
    }
}
