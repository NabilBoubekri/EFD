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
    
    init() {}

    func login(email: String, password: String) async -> Bool {
        do {
            let result = try await AuthService.shared.login(email: email, password: password)

            // Mise à jour de l'état en mémoire
            self.userEmail = result.user.email
            self.userRole = result.user.role
            self.isAuthenticated = true

            // Stockage persistant uniforme
            UserDefaults.standard.set(result.access_token, forKey: "access_token")
            UserDefaults.standard.set(result.refresh_token, forKey: "refresh_token")
            UserDefaults.standard.set(result.user.email, forKey: "user_email")
            UserDefaults.standard.set(result.user.role, forKey: "user_role")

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
            self.userRole = UserDefaults.standard.string(forKey: "user_role") ?? ""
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


}

extension AuthViewModel {
    static var preview: AuthViewModel {
        let vm = AuthViewModel()
        vm.userEmail = "livreur@test.fr"
        vm.userRole = "COURSIER"
        vm.isAuthenticated = true
        return vm
    }
}
