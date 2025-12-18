//
//  RegisterViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI
import Combine

@MainActor
final class RegisterViewModel: ObservableObject {

    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let authService: AuthService
    private let session: SessionViewModel

    init(
        authService: AuthService = AuthService(),
        session: SessionViewModel
    ) {
        self.authService = authService
        self.session = session
    }

    func register() async {
        guard !email.isEmpty, !password.isEmpty, !confirmPassword.isEmpty else {
            errorMessage = "Veuillez remplir tous les champs."
            return
        }
        
        guard password == confirmPassword else {
            errorMessage = "Les mots de passe ne correspondent pas."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            try await authService.register(email: email, password: password)
            session.refreshSessionState()
        } catch {
            errorMessage = "Erreur lors de la création du compte."
        }
        
        isLoading = false
    }
}
