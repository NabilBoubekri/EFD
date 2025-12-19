//
//  CouriersService.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

final class CouriersService {
    static let shared = CouriersService()
    private init() {}

    private var token: String? { AuthViewModel.shared.accessToken }

    func getCouriers() async throws -> [User] {
        try await APIClient.shared.request("/courier", token: token)
    }
}
