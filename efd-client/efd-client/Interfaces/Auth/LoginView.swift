//
//  LoginView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 02/12/2025.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var session: SessionViewModel
    @StateObject private var vm: LoginViewModel

    init(session: SessionViewModel) {
        _vm = StateObject(wrappedValue: LoginViewModel(session: session))
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Connexion")
                    .font(.largeTitle)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)

                TextField("Email", text: $vm.email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)

                SecureField("Mot de passe", text: $vm.password)
                    .textFieldStyle(.roundedBorder)

                if let error = vm.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Button {
                    Task { await vm.login() }
                } label: {
                    if vm.isLoading {
                        ProgressView()
                    } else {
                        Text("Se connecter")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)

                NavigationLink {
                    RegisterView(session: session)
                } label: {
                    Text("Créer un compte")
                        .font(.footnote)
                }
                .padding(.top, 8)
                
                NavigationLink {
                    TrackPackageView()
                } label: {
                    Text("Continuer sans compte")
                        .font(.footnote)
                }
                .padding(.top, 8)


                Spacer()
            }
            .padding()
        }
    }
}


#Preview {
    LoginView(session: .init())
}
