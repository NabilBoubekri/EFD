//
//  EditPackageViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 17/12/2025.
//

import SwiftUI
import Combine

@MainActor
final class EditPackageViewModel: ObservableObject {
    // pickup
    @Published var pickupStreet = ""
    @Published var pickupCity = ""
    @Published var pickupPostalCode = ""
    @Published var pickupCountry = ""

    // delivery
    @Published var deliveryStreet = ""
    @Published var deliveryCity = ""
    @Published var deliveryPostalCode = ""
    @Published var deliveryCountry = ""

    // weight
    @Published var weightText = ""

    // ui
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: PackageService
    private let packageId: String

    init(package: Package, service: PackageService = PackageService()) {
        self.service = service
        self.packageId = package.id

        pickupStreet = package.pickupAddress.street
        pickupCity = package.pickupAddress.city
        pickupPostalCode = package.pickupAddress.postalCode
        pickupCountry = package.pickupAddress.country

        deliveryStreet = package.deliveryAddress.street
        deliveryCity = package.deliveryAddress.city
        deliveryPostalCode = package.deliveryAddress.postalCode
        deliveryCountry = package.deliveryAddress.country
    }

    func save() async -> Package? {
        guard !pickupStreet.isEmpty,
              !pickupCity.isEmpty,
              !pickupPostalCode.isEmpty,
              !pickupCountry.isEmpty,
              !deliveryStreet.isEmpty,
              !deliveryCity.isEmpty,
              !deliveryPostalCode.isEmpty,
              !deliveryCountry.isEmpty else {
            errorMessage = "Veuillez remplir toutes les informations."
            return nil
        }

        guard let weight = Double(weightText), weight > 0 else {
            errorMessage = "Poids invalide."
            return nil
        }

        isLoading = true
        errorMessage = nil

        let req = UpdatePackageRequest(
            pickupAddress: UpdateAddressPayload(
                street: pickupStreet,
                city: pickupCity,
                postalCode: pickupPostalCode,
                country: pickupCountry
            ),
            deliveryAddress: UpdateAddressPayload(
                street: deliveryStreet,
                city: deliveryCity,
                postalCode: deliveryPostalCode,
                country: deliveryCountry
            ),
            weight: weight
        )

        do {
            let updated = try await service.updatePackage(id: packageId, request: req)
            isLoading = false
            return updated
        } catch {
            print("updatePackage error:", error)
            errorMessage = "Impossible de modifier le colis."
            isLoading = false
            return nil
        }
    }
}
