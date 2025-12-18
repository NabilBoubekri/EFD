//
//  TokenStore.swift
//  efd-client
//
//  Created by Nabil Boubekri on 06/12/2025.
//

protocol TokenStore {
    func save(accessToken: String, refreshToken: String)
    func loadTokens() -> (accessToken: String, refreshToken: String)?
    func clear()
}
