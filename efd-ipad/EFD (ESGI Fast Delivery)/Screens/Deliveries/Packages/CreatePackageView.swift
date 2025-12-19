//
//  CreatePackageView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 19/12/2025.
//


import SwiftUI

struct CreatePackageView: View {
    
    @Binding var isCreating: Bool
    
    // Package
    @State private var trackingId = ""
    @State private var weight = ""
    
    // Status (optionnel)
    @State private var status: PackageStatus = .pending
    
    // Addresses
    @State private var pickupAddress = CreateAddress()
    @State private var deliveryAddress = CreateAddress()
    
    @State private var errorMessage: String?
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    
                    header
                    
                    packageInfoSection
                    pickupAddressSection
                    deliveryAddressSection
                    Menu {
                        ForEach(PackageStatus.allCases) { s in
                            Button {
                                status = s
                            } label: {
                                Text(s.label)
                            }
                        }
                    } label: {
                        HStack {
                            Text(status.label)
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                    }
                    
                    createButton
                }
                .padding(40)
            }
        }
        .navigationTitle("Nouveau colis")
    }
    
    
    
    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Créer un colis")
                .font(.largeTitle.bold())
                .foregroundColor(.white)
            
            Text("Informations du colis")
                .foregroundColor(.gray)
        }
    }
    
    
    private var packageInfoSection: some View {
        section(title: "Colis") {
            TextField("Tracking ID (optionnel)", text: $trackingId)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            
            TextField("Poids (kg)", text: $weight)
                .keyboardType(.decimalPad)
        }
    }
    
    
    private var pickupAddressSection: some View {
        section(title: "Adresse de ramassage") {
            addressFields(address: $pickupAddress)
        }
    }
    
    
    private var deliveryAddressSection: some View {
        section(title: "Adresse de livraison") {
            addressFields(address: $deliveryAddress)
        }
    }

    
    
    private var createButton: some View {
        VStack(spacing: 12) {
            
            if let errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
            }
            
            Button("Créer le colis") {
                submit()
            }
            .buttonStyle(.borderedProminent)
        }
    }
    
    private func section<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
            
            VStack(spacing: 12) {
                content()
            }
            .padding(20)
            .background(Color.white.opacity(0.05))
            .cornerRadius(16)
        }
    }
    
    private func addressFields(address: Binding<CreateAddress>) -> some View {
        Group {
            TextField("Rue", text: address.street)
            TextField("Ville", text: address.city)
            TextField("Code postal", text: address.postalCode)
            TextField("Pays", text: address.country)
        }
    }
    
    private func submit() {

        guard !weight.isEmpty else {
            errorMessage = "Le poids est obligatoire"
            return
        }

        Task {
            do {
                try await PackagesService.shared.createPackage(
                    trackingId: trackingId.isEmpty ? "" : trackingId,
                    weight: weight,
                    status: status,
                    pickupAddress: pickupAddress,
                    deliveryAddress: deliveryAddress
                )
                isCreating = false
            } catch {
                errorMessage = "Erreur lors de la création du colis"
            }
        }
    }

}
