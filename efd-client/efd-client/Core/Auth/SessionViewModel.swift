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

    init(tokenStore: TokenStore = DefaultTokenStore()) {
        self.tokenStore = tokenStore
        Task { await restoreSession() }
    }

    func restoreSession() async {
        isRestoring = true
        defer { isRestoring = false }

        if tokenStore.loadTokens() != nil {
            isAuthenticated = true
        } else {
            isAuthenticated = false
        }
    }

    func logout() {
        tokenStore.clear()
        isAuthenticated = false
    }

    func refreshSessionState() {
        isAuthenticated = (tokenStore.loadTokens() != nil)
    }
}
