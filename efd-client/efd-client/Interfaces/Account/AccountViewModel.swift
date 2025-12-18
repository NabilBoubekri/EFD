//
//  AccountViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI
import Combine

@MainActor
final class AccountViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var user: UserResponse?

    private let authService: AuthService

    init(authService: AuthService = AuthService()) {
        self.authService = authService
    }

    func remoteLogout() async {
        isLoading = true
        errorMessage = nil
        do {
            try await authService.logout()
        } catch {
            print("logout error:", error)
            errorMessage = "Erreur lors de la déconnexion distante."
        }
        isLoading = false
    }
    
    func loadCurrentUser() async {
            isLoading = true
            errorMessage = nil

            do {
                let user = try await authService.getCurrentUser()
                self.user = user
            } catch {
                print("getCurrentUser error:", error)
                errorMessage = "Impossible de charger les informations du compte."
            }

            isLoading = false
        }
}
