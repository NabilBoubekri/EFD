//
//  NewPackageView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI

struct NewPackageView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = NewPackageViewModel()

    let onCreated: (Package) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Adresse d'envoi") {
                    TextField("Rue", text: $vm.pickupStreet)
                    TextField("Ville", text: $vm.pickupCity)
                    TextField("Code postal", text: $vm.pickupPostalCode)
                    TextField("Pays", text: $vm.pickupCountry)
                }

                Section("Adresse de livraison") {
                    TextField("Rue", text: $vm.deliveryStreet)
                    TextField("Ville", text: $vm.deliveryCity)
                    TextField("Code postal", text: $vm.deliveryPostalCode)
                    TextField("Pays", text: $vm.deliveryCountry)
                }

                Section("Poids") {
                    TextField("Poids en kg", text: $vm.weightText)
                        .keyboardType(.decimalPad)
                }

                Section("Tarif") {
                    if let price = vm.estimatedPrice {
                        Text(String(format: "Frais de livraison : %.2f €", price))
                            .font(.headline)
                    } else {
                        Text("Appuyez sur \"Calculer le prix\" pour estimer le tarif.")
                            .foregroundColor(.secondary)
                            .font(.footnote)
                    }

                    Button("Calculer le prix") {
                        vm.calculatePrice()
                    }
                }

                if let error = vm.errorMessage {
                    Section {
                        Text(error)
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Nouveau colis")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        Task {
                            if let pkg = await vm.createPackage() {
                                onCreated(pkg)
                                dismiss()
                            }
                        }
                    } label: {
                        if vm.isLoading {
                            ProgressView()
                        } else {
                            Text("Payer et créer")
                        }
                    }
                    .disabled(vm.estimatedPrice == nil || vm.isLoading)
                }
            }
        }
    }
}
