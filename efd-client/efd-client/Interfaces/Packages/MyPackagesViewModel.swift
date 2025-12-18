//
//  MyPackagesViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI
import Combine

@MainActor
final class MyPackagesViewModel: ObservableObject {
    @Published var packages: [Package] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service: PackageService

    init(service: PackageService = PackageService()) {
        self.service = service
    }

    func loadPackages() async {
        isLoading = true
        errorMessage = nil

        do {
            let result = try await service.getMyPackages()
            packages = result
        } catch {
            errorMessage = "Impossible de charger vos colis."
            print("getMyPackages error:", error)
        }

        isLoading = false
    }

    func delete(at offsets: IndexSet) async {
        guard let index = offsets.first else { return }
        let pkg = packages[index]

        do {
            try await service.deletePackage(id: pkg.id)
            packages.remove(atOffsets: offsets)
        } catch {
            errorMessage = "Impossible de supprimer ce colis."
            print("deletePackage error:", error)
        }
    }
}
