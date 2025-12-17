//
//  AuthService.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 16/12/2025.
//


import Foundation

class AuthService {

    static let shared = AuthService()
    private init() {}

    func login(email: String, password: String) async throws -> LoginResponse {
        let url = URL(string: "\(APIConfig.baseURL)/auth/login")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = [
            "email": email,
            "password": password
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: request)

        // 🔍 LOG STATUS CODE
        if let httpResponse = response as? HTTPURLResponse {
            print("🟢 STATUS CODE:", httpResponse.statusCode)
        }

        // 🔍 LOG RAW JSON
        if let raw = String(data: data, encoding: .utf8) {
            print("📦 RAW RESPONSE:")
            print(raw)
        }

        // 🔴 Tentative de décodage
        return try JSONDecoder().decode(LoginResponse.self, from: data)
    }
}
