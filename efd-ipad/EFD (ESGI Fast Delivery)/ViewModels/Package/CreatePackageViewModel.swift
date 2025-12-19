//
//  CreatePackageViewModel.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 19/12/2025.
//

import SwiftUI
import Combine
@MainActor
final class CreatePackageViewModel: ObservableObject {

    @Published var isLoading = false
    @Published var errorMessage: String?

    func create(
        trackingId: String,
        weight: String?,
        status: PackageStatus?,
        pickupAdress: CreateAddress,
        deliveryAdress: CreateAddress
        
    ) async -> Bool {

        isLoading = true
        errorMessage = nil

        do {
            try await PackagesService.shared.createPackage(
                trackingId: trackingId,
                weight: weight ?? "N/A",
                status: status ?? .pending,
                pickupAddress: pickupAdress,
                deliveryAddress: deliveryAdress
                
                
            )
            return true
        } catch {
            errorMessage = "Erreur lors de la création du colis"
            isLoading = false

            return false

        }
        
        
    }
}
