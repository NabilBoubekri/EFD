//
//  SessionViewModel.swift
//  efd-client
//
//  Created by Nabil Boubekri on 02/12/2025.
//

import SwiftUI
import Combine

@MainActor
final class SessionViewModel: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var isRestoring: Bool = false

    private let tokenStore: TokenStore
    private let api: ApiClient

    init(
        tokenStore: TokenStore = DefaultTokenStore(),
        api: ApiClient = .shared
    ) {
        self.tokenStore = tokenStore
        self.api = api

        Task { await restoreSession() }
    }

    func restoreSession() async {
        isRestoring = true
        defer { isRestoring = false }

        guard let tokens = tokenStore.loadTokens() else {
            isAuthenticated = false
            return
        }

        api.setAccessToken(tokens.accessToken)
        api.setRefreshToken(tokens.refreshToken)

        isAuthenticated = true
    }

    func logout() {
        tokenStore.clear()
        api.setAccessToken("")
        api.setRefreshToken("")
        isAuthenticated = false
    }

    func refreshSessionState() {
        if let tokens = tokenStore.loadTokens() {
            api.setAccessToken(tokens.accessToken)
            api.setRefreshToken(tokens.refreshToken)
            isAuthenticated = true
        } else {
            isAuthenticated = false
        }
    }
}
