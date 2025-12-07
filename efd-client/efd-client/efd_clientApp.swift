//
//  efd_clientApp.swift
//  efd-client
//
//  Created by Nabil Boubekri on 26/11/2025.
//

import SwiftUI

@main
struct efd_clientApp: App {
    @StateObject var session = SessionViewModel()
  
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(session)
        }
    }
}
