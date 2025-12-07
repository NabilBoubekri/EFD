//
//  RegisterView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI

struct RegisterView: View {
    @StateObject private var vm: RegisterViewModel
    @Environment(\.dismiss) private var dismiss

    init(session: SessionViewModel) {
        _vm = StateObject(wrappedValue: RegisterViewModel(session: session))
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("Créer un compte")
                .font(.largeTitle)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)

            TextField("Email", text: $vm.email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)

            SecureField("Mot de passe", text: $vm.password)
                .textFieldStyle(.roundedBorder)

            SecureField("Confirmer le mot de passe", text: $vm.confirmPassword)
                .textFieldStyle(.roundedBorder)

            if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            Button {
                Task { await vm.register() }
            } label: {
                if vm.isLoading {
                    ProgressView()
                } else {
                    Text("Créer mon compte")
                        .frame(maxWidth: .infinity)
                }
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)

            Spacer()

            Button {
                dismiss()
            } label: {
                Text("Déjà un compte ? Se connecter")
                    .font(.footnote)
            }
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    RegisterView(session: .init())
}