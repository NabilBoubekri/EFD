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
                Text("Vous êtes connecté.")
                    .foregroundColor(.primary)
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
    }
}
