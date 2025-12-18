//
//  AccountView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI

struct AccountView: View {
    @EnvironmentObject var session: SessionViewModel
    @StateObject private var vm = AccountViewModel()

    var body: some View {
        Form {
            Section("Mon compte") {
                if vm.isLoading {
                    ProgressView()
                } else if let user = vm.user {
                    Text("Vous êtes connecté en tant que : \(user.email).")
                        .foregroundColor(.primary)
                } else {
                    Text("Vous êtes connecté.")
                        .foregroundColor(.primary)
                }
            }

            if let error = vm.errorMessage {
                Section {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.footnote)
                }
            }

            Section {
                Button(role: .destructive) {
                    Task {
                        await vm.remoteLogout()
                        session.logout()
                    }
                } label: {
                    if vm.isLoading {
                        HStack {
                            Spacer()
                            ProgressView()
                            Spacer()
                        }
                    } else {
                        Text("Se déconnecter")
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
            }
        }
        .navigationTitle("Compte")
        .task {
            await vm.loadCurrentUser()
        }
    }
}

#Preview {
    AccountView()
}
