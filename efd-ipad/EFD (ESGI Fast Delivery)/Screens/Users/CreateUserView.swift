//
//  CreateUserView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 19/12/2025.
//


import SwiftUI

struct CreateUserView: View {

    @State private var email = ""
    @State private var role: UserRole = .courier
    
    @Binding var isCreating: Bool
    
    @State private var errorMessage: String?
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 24) {

                Text("Créer un utilisateur")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                VStack(spacing: 16) {

                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)

                    Picker("Rôle", selection: $role) {
                        Text("Livreur").tag(UserRole.courier)
                        Text("Admin").tag(UserRole.admin)
                        Text("Client").tag(UserRole.client)
                    }
                    .pickerStyle(.segmented)
                }
                .padding(24)
                .background(Color.white.opacity(0.05))
                .cornerRadius(20)

                Button("Créer le livreur") {
                    Task {
                        do {
                            try await UsersService.shared.createLivreur(email: email, role: .courier)
                            isCreating = false
                        } catch {
                            errorMessage = "Erreur lors de la création"
                        }
                    }
                }

                .buttonStyle(.borderedProminent)

                Spacer()
            }
            .padding(40)
        }
        .navigationTitle("Nouvel utilisateur")
    }
}
