//
//  efd_iphoneApp.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 25/10/2025.
//

import SwiftUI

@main
struct efd_iphoneApp: App {
    init() {
            AuthViewModel.shared.loadSession()
        }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
