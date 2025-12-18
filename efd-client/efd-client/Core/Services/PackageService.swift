//
//  PackageService.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import Foundation

final class PackageService {
    private let api: ApiClient

    init(api: ApiClient = .shared) {
        self.api = api
    }

    func getMyPackages() async throws -> [Package] {
        let endpoint = Endpoint(
            method: .GET,
            path: "/packages/me",
            requiresAuth: true
        )
        return try await api.request(endpoint)
    }

    func deletePackage(id: String) async throws {
        let endpoint = Endpoint(
            method: .DELETE,
            path: "/packages/\(id)",
            requiresAuth: true
        )

        struct EmptyResponse: Decodable {}
        _ = try await api.request(endpoint) as EmptyResponse
    }

    func createPackage(_ request: CreatePackageRequest) async throws -> Package {
        let endpoint = Endpoint(
            method: .POST,
            path: "/packages",
            requiresAuth: true
        )

        return try await api.request(endpoint, body: request)
    }
    
    func updatePackage(id: String, request: UpdatePackageRequest) async throws -> Package {
        let endpoint = Endpoint(
            method: .PATCH,
            path: "/packages/\(id)",
            requiresAuth: true
        )
        return try await api.request(endpoint, body: request)
    }
}
