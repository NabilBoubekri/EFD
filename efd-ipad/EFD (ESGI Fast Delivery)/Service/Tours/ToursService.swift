//
//  ToursService.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

struct CreateTourBody: Encodable {
    let date: String // ISO string
    let courierId: String?
    let packageIds: [String]
}

struct AssignTourBody: Encodable {
    let courierId: String
}

final class ToursService {
    static let shared = ToursService()
    private init() {}

    private var token: String? { AuthViewModel.shared.accessToken }

    func getTours(date: String? = nil, status: String? = nil, courierId: String? = nil) async throws -> [TourDTO] {
        var q: [URLQueryItem] = []
        if let date { q.append(.init(name: "date", value: date)) }
        if let status { q.append(.init(name: "status", value: status)) }
        if let courierId { q.append(.init(name: "courierId", value: courierId)) }

        return try await APIClient.shared.request("/tours", query: q, token: token)
    }

    func getTour(id: String) async throws -> TourDTO {
        try await APIClient.shared.request("/tours/\(id)", token: token)
    }

    func createTour(dateISO: String, courierId: String?, packageIds: [String]) async throws -> TourDTO {
        let body = CreateTourBody(date: dateISO, courierId: courierId, packageIds: packageIds)
        return try await APIClient.shared.request("/tours", method: "POST", body: body, token: token)
    }

    func assignTour(tourId: String, courierId: String) async throws -> TourDTO {
        let body = AssignTourBody(courierId: courierId)
        return try await APIClient.shared.request("/tours/\(tourId)/assign", method: "POST", body: body, token: token)
    }

    func unassignTour(tourId: String) async throws -> TourDTO {
        try await APIClient.shared.request("/tours/\(tourId)/unassign", method: "POST", token: token)
    }
    
    func deleteTour(tourId: String) async throws {
        struct Empty: Decodable {}
        _ = try await APIClient.shared.request("/tours/\(tourId)", method: "DELETE", token: token) as Empty
    }

}
