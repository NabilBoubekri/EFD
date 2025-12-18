//
//  EditPackageView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 17/12/2025.
//

import SwiftUI

struct EditPackageView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm: EditPackageViewModel

    let onUpdated: (Package) -> Void

    init(package: Package, onUpdated: @escaping (Package) -> Void) {
        _vm = StateObject(wrappedValue: EditPackageViewModel(package: package))
        self.onUpdated = onUpdated
    }

    var body: some View {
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

            if let error = vm.errorMessage {
                Section {
                    Text(error).foregroundColor(.red)
                }
            }
        }
        .navigationTitle("Modifier le colis")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Annuler") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Enregistrer") {
                    Task {
                        if let updated = await vm.save() {
                            onUpdated(updated)
                            dismiss()
                        }
                    }
                }
                .disabled(vm.isLoading)
            }
        }
    }
}
