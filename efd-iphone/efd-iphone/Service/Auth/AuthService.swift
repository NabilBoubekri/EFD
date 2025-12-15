//
//  AuthService.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 23/11/2025.
//


import Foundation

class AuthService {
    static let shared = AuthService()
    private init() {}

    struct LoginRequest: Codable {
        let email: String
        let password: String
    }

    struct LoginResponse: Codable {
        let access_token: String
        let refresh_token: String
        let user: UserInfo
    }

    struct UserInfo: Codable {
        let id: String
        let email: String
        let role: String
    }

    func login(email: String, password: String) async throws -> LoginResponse {

        guard let url = URL(string: "https://nonresonant-sickeningly-tonie.ngrok-free.dev/auth/login") else { //ou 192.168.0.41
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = LoginRequest(email: email, password: password)
        request.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(LoginResponse.self, from: data)
    }
}
