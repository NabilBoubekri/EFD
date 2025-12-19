//
//  UsersService.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation

final class UsersService {

    static let shared = UsersService()
    private init() {}

    private var accessToken: String? {
        UserDefaults.standard.string(forKey: "access_token")
    }

    func fetchAllUsers() async throws -> [User] {

        guard let token = accessToken else {
            throw URLError(.userAuthenticationRequired)
        }

        let url = URL(string: "\(APIConfig.baseURL)/users")!
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        
         //print("response: \(String(data: data, encoding: .utf8) ?? "no data")")
        return try JSONDecoder.iso8601WithMilliseconds
            .decode([User].self, from: data)
        
        
    }
    
    
    func createLivreur(
        email: String,
        role: UserRole
    ) async throws {

        guard let token = UserDefaults.standard.string(forKey: "access_token") else {
            throw URLError(.userAuthenticationRequired)
        }

        let url = URL(string: "\(APIConfig.baseURL)/users")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "email": email,
            "password": "Livreur123$",
            "role": "LIVREUR"
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (_, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
    }

}
