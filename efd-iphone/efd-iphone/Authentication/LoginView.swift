//
//  LoginView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 26/10/2025.
//

import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isLoading: Bool = false
    @State private var showError: Bool = false
    @State private var errorMessage: String = ""
    @StateObject private var auth = AuthViewModel.shared

    var body: some View {
        ZStack {
            
            // FOND NOIR SIMPLE
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "box.truck.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.white)
                    
                    Text("EFD-Livreur Pro")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Connectez-vous à votre espace")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.top, 50)
                
                
                // Formulaire
                VStack(spacing: 20) {
                    
                    // Email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        HStack {
                            Image(systemName: "envelope")
                                .foregroundColor(.gray)
                            
                            TextField("votre@email.com", text: $email)
                                .textContentType(.emailAddress)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color(.darkGray))
                        .cornerRadius(12)
                    }
                    
                    // Password
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Mot de passe")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        HStack {
                            Image(systemName: "lock")
                                .foregroundColor(.gray)
                            
                            SecureField("••••••••", text: $password)
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color(.darkGray))
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 30)
                
                
                // Bouton connexion
                Button(action: handleLogin) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Text("Se connecter")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.gray.opacity(0.3))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(isLoading)
                .padding(.horizontal, 30)
                
                
                Button("Mot de passe oublié ?") {}
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Spacer()
                
                VStack(spacing: 10) {
                    Text("Problème de connexion ?")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Button("Contacter l'administrateur") {}
                        .font(.caption)
                        .foregroundColor(.white)
                }
                .padding(.bottom, 30)
            }
            
            
            // ALERTE ERREUR
            if showError {
                VStack {
                    Text(errorMessage)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.red.opacity(0.9))
                        .cornerRadius(10)
                        .padding(.top, 40)
                    Spacer()
                }
            }
        }
    }

    private func handleLogin() {
        guard !email.isEmpty, !password.isEmpty else {
            showError(message: "Veuillez remplir tous les champs")
            return
        }

        isLoading = true

        Task {
            let success = await auth.login(email: email, password: password)
            isLoading = false

            if !success {
                showError(message: "Email ou mot de passe incorrect")
            }
        }
    }
    
    private func showError(message: String) {
        errorMessage = message
        showError = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            withAnimation { showError = false }
        }
    }
}



#Preview {
    LoginView()
}
