//
//  LoginViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 02/12/2025.
//

import SwiftUI
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let authService: AuthService
    private let session: SessionViewModel

    init(authService: AuthService = AuthService(),
         session: SessionViewModel) {
        self.authService = authService
        self.session = session
    }

    func login() async {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Veuillez renseigner email et mot de passe."
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            try await authService.login(email: email, password: password)
            session.refreshSessionState()
        } catch {
            errorMessage = "Identifiants incorrects ou erreur réseau."
        }

        isLoading = false
    }
}
