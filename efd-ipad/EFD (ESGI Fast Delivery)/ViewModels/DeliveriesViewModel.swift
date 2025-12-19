//
//  DeliveriesViewModel.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation
import SwiftUI
import Combine

@MainActor
final class DeliveriesViewModel: ObservableObject {

    @Published var packages: [Package] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    func loadPackages() async {
        isLoading = true
        errorMessage = nil

        do {
            packages = try await PackagesService.shared.fetchAllPackages()
            
            //log
            
        } catch {
            errorMessage = "Erreur lors du chargement des packages"
            print("❌ Packages error:", error)
        }

        isLoading = false
    }
    
    
    
}
