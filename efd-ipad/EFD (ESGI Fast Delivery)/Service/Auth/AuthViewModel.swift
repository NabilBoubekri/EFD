//
//  AuthViewModel.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 16/12/2025.
//


import Foundation
import Combine

@MainActor
class AuthViewModel: ObservableObject {

    @Published var isAuthenticated = false
    @Published var userEmail: String = ""
    @Published var userRole: UserRole?

    static let shared = AuthViewModel()

    private init() {}

    func login(email: String, password: String) async -> Bool {
        do {
            let result = try await AuthService.shared.login(
                email: email,
                password: password
            )

            // État en mémoire
            self.userEmail = result.user.email
            self.userRole = result.user.role
            self.isAuthenticated = true

            // Persistance
            UserDefaults.standard.set(result.access_token, forKey: "access_token")
            UserDefaults.standard.set(result.refresh_token, forKey: "refresh_token")
            UserDefaults.standard.set(result.user.email, forKey: "user_email")
            UserDefaults.standard.set(result.user.role.rawValue, forKey: "user_role")

            return true

        } catch {
            print("Login error:", error)
            return false
        }
    }

    func loadSession() {
        let token = UserDefaults.standard.string(forKey: "access_token")

        if token != nil {
            self.userEmail = UserDefaults.standard.string(forKey: "user_email") ?? ""
            
            if let roleRaw = UserDefaults.standard.string(forKey: "user_role"){
                self.userRole = UserRole(rawValue: roleRaw)
            }
            self.isAuthenticated = true
        } else {
            self.isAuthenticated = false
        }
    }

    func logout() {
        UserDefaults.standard.removeObject(forKey: "access_token")
        UserDefaults.standard.removeObject(forKey: "refresh_token")
        UserDefaults.standard.removeObject(forKey: "user_email")
        UserDefaults.standard.removeObject(forKey: "user_role")

        self.isAuthenticated = false
    }
    
    var accessToken: String? {
        UserDefaults.standard.string(forKey: "access_token")
    }
}
