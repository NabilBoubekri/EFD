//
//  DefaultTokenStore.swift
//  efd-client
//
//  Created by Nabil Boubekri on 06/12/2025.
//

import Foundation

final class DefaultTokenStore: TokenStore {
    private let accessKey = "accessToken"
    private let refreshKey = "refreshToken"

    func save(accessToken: String, refreshToken: String) {
        UserDefaults.standard.set(accessToken, forKey: accessKey)
        UserDefaults.standard.set(refreshToken, forKey: refreshKey)
    }

    func loadTokens() -> (accessToken: String, refreshToken: String)? {
        guard
            let access = UserDefaults.standard.string(forKey: accessKey),
            let refresh = UserDefaults.standard.string(forKey: refreshKey)
        else { return nil }
        return (access, refresh)
    }

    func clear() {
        UserDefaults.standard.removeObject(forKey: accessKey)
        UserDefaults.standard.removeObject(forKey: refreshKey)
    }
}
