//
//  PackagesService.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

final class PackageService {
    static let shared = PackageService()
    private init() {}

    private var token: String? { AuthViewModel.shared.accessToken }

    func getPackages(status: String? = nil) async throws -> [PackageDTO] {
        var q: [URLQueryItem] = []
        if let status { q.append(.init(name: "status", value: status)) }
        return try await APIClient.shared.request("/packages", query: q, token: token)
    }
}
