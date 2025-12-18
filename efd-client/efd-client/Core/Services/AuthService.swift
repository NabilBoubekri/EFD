//
//  AuthService.swift
//  efd-client
//
//  Created by Nabil Boubekri on 02/12/2025.
//

import Foundation

final class AuthService {
    private let api: ApiClient
    private let tokenStore: TokenStore
    
    init (api: ApiClient = .shared, tokenStore: TokenStore = DefaultTokenStore()) {
        self.api = api
        self.tokenStore = tokenStore
    }
    
    func login(email: String, password: String) async throws {
        let endpoints = Endpoint(method: .POST, path: "/auth/login", requiresAuth: false)
        let body = LoginRequest(email: email, password: password)
        let response: LoginResponse = try await api.request(endpoints, body: body)
        
        tokenStore.save(accessToken: response.access_token, refreshToken: response.refresh_token)
    }
    
    func register(email: String, password: String) async throws {
        let endpoints = Endpoint(method: .POST, path: "/auth/register", requiresAuth: false)
        let body = RegisterRequest(email: email, password: password, role: "CLIENT")
        let response: LoginResponse = try await api.request(endpoints, body: body)
        
        tokenStore.save(accessToken: response.access_token, refreshToken: response.refresh_token)
    }
    
    func logout() async throws {
        let endpoints = Endpoint(method: .POST, path: "/auth/logout", requiresAuth: true)
        let _: EmptyResponse = try await api.request(endpoints)
        tokenStore.clear()
    }
    
    func refreshTokens() async throws {
            guard let tokens = tokenStore.loadTokens() else {
                throw URLError(.userAuthenticationRequired)
            }

            let endpoint = Endpoint(
                method: .POST,
                path: "/auth/refresh",
                requiresAuth: true
            )

            let body = RefreshRequest(refreshToken: tokens.refreshToken)

            let response: RefreshResponse = try await api.request(endpoint, body: body, useRefreshToken: true)

            tokenStore.save(
                accessToken: response.access_token,
                refreshToken: response.refresh_token
            )

            api.setAccessToken(response.access_token)
            api.setRefreshToken(response.refresh_token)
        }
    
    func getCurrentUser() async throws -> UserResponse {
        let endpoints = Endpoint(method: .GET, path: "/auth/me", requiresAuth: true)
        let response: UserResponse = try await api.request(endpoints)
        return response
    }
}
