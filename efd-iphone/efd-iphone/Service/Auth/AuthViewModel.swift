//
//  AuthViewModel.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 23/11/2025.
//


import Foundation

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var userEmail: String = ""
    @Published var userRole: String = ""

    static let shared = AuthViewModel()
    
    private init() {}

    func login(email: String, password: String) async -> Bool {
        do {
            let result = try await AuthService.shared.login(email: email, password: password)

            // Stockage des données
            self.isAuthenticated = true
            self.userEmail = result.user.email
            self.userRole = result.user.role

            // Stockage token si besoin
            UserDefaults.standard.set(result.access_token, forKey: "accessToken")
            UserDefaults.standard.set(result.refresh_token, forKey: "refreshToken")

            return true
        } catch {
            print("Login error:", error)
            return false
        }
    }

    func logout() {
        isAuthenticated = false
        userEmail = ""
        userRole = ""

        UserDefaults.standard.removeObject(forKey: "accessToken")
        UserDefaults.standard.removeObject(forKey: "refreshToken")
    }
}
