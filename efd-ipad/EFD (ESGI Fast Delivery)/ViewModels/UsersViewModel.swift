//
//  UsersViewModel.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation
import SwiftUI
import Combine

@MainActor
final class UsersViewModel: ObservableObject {
    
    @Published var users: [User] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    
    func loadUsers() async {
        errorMessage = nil

        do {
            users = try await UsersService.shared.fetchAllUsers()
            //print("Users list: \(users)")
            //log
            
        } catch {
            errorMessage = "Erreur lors du chargement des packages"
            print("❌ Users error:", error)
        }

        isLoading = false
    }
    
}
