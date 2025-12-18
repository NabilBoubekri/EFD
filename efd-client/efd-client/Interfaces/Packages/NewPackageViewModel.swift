//
//  NewPackageViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI
import Combine

@MainActor
final class NewPackageViewModel: ObservableObject {
    @Published var pickupStreet = ""
    @Published var pickupCity = ""
    @Published var pickupPostalCode = ""
    @Published var pickupCountry = ""

    @Published var deliveryStreet = ""
    @Published var deliveryCity = ""
    @Published var deliveryPostalCode = ""
    @Published var deliveryCountry = ""

    @Published var weightText = ""

    @Published var estimatedPrice: Double?
    
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: PackageService

    init(service: PackageService = PackageService()) {
        self.service = service
    }

    func createPackage() async -> Package? {
        guard !pickupStreet.isEmpty,
              !pickupCity.isEmpty,
              !pickupPostalCode.isEmpty,
              !pickupCountry.isEmpty,
              !deliveryStreet.isEmpty,
              !deliveryCity.isEmpty,
              !deliveryPostalCode.isEmpty,
              !deliveryCountry.isEmpty else {
            errorMessage = "Veuillez remplir toutes les adresses."
            return nil
        }

        guard let weight = Double(weightText), weight > 0 else {
            errorMessage = "Veuillez saisir un poids valide."
            return nil
        }

        isLoading = true
        errorMessage = nil

        let pickup = CreateAddressPayload(
            street: pickupStreet,
            city: pickupCity,
            postalCode: pickupPostalCode,
            country: pickupCountry
        )

        let delivery = CreateAddressPayload(
            street: deliveryStreet,
            city: deliveryCity,
            postalCode: deliveryPostalCode,
            country: deliveryCountry
        )

        let request = CreatePackageRequest(
            pickupAddress: pickup,
            deliveryAddress: delivery,
            weight: weight
        )

        do {
            let created = try await service.createPackage(request)
            isLoading = false
            return created
        } catch {
            print("createPackage error:", error)
            errorMessage = "Impossible de créer le colis."
            isLoading = false
            return nil
        }
    }
    
    func calculatePrice() {
            guard let weight = Double(weightText), weight > 0 else {
                errorMessage = "Veuillez saisir un poids valide avant de calculer le prix."
                estimatedPrice = nil
                return
            }

            let base: Double = 5.0
            let perKg: Double = 1.5
            estimatedPrice = base + perKg * weight
            errorMessage = nil
        }
}
