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
            // Arrière-plan en dégradé de gris
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(.systemGray6),
                    Color(.systemGray5),
                    Color(.systemGray4)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "box.truck.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.black)
                    
                    Text("EFD-Livreur Pro")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                    
                    Text("Connectez-vous à votre espace")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.top, 50)
                
                // Formulaire de connexion
                VStack(spacing: 20) {
                    // Champ email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                        
                        HStack {
                            Image(systemName: "envelope")
                                .foregroundColor(.gray)
                            
                            TextField("votre@email.com", text: $email)
                                .textContentType(.emailAddress)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    }
                    
                    // Champ mot de passe
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Mot de passe")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                        
                        HStack {
                            Image(systemName: "lock")
                                .foregroundColor(.gray)
                            
                            SecureField("••••••••", text: $password)
                                .textContentType(.password)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    }
                }
                .padding(.horizontal, 30)
                
                // Bouton de connexion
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
                    .background(isLoading ? Color.gray : Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                }
                .disabled(isLoading)
                .padding(.horizontal, 30)
                
                // Lien mot de passe oublié
                Button("Mot de passe oublié ?") {
                    // Action pour mot de passe oublié
                }
                .font(.caption)
                .foregroundColor(.gray)
                
                Spacer()
                
                // Footer
                VStack(spacing: 10) {
                    Text("Problème de connexion ?")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Button("Contacter l'administrateur") {
                        // Action contact admin
                    }
                    .font(.caption)
                    .foregroundColor(.black)
                }
                .padding(.bottom, 30)
            }
            
            // Alert d'erreur
            if showError {
                VStack {
                    //
                }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: isLoading)
        .animation(.easeInOut(duration: 0.3), value: showError)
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
        
        // Auto-dismiss après 3 secondes
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            withAnimation {
                showError = false
            }
        }
    }
}


#Preview {
    LoginView()
}
