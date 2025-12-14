//
//  login.swift
//  efd-client
//
//  Created by Nabil Boubekri on 03/12/2025.
//

struct LoginRequest: Encodable {
    let email: String
    let password: String
}

struct LoginResponse: Decodable {
    let accessToken: String
    let refreshToken: String
}

struct RegisterRequest: Encodable {
    let email: String
    let password: String
    let role: String
}

struct EmptyResponse: Decodable {}

struct RefreshRequest: Encodable {
    let refreshToken: String
}

struct RefreshResponse: Decodable {
    let accessToken: String
    let refreshToken: String
}

struct UserResponse: Decodable {
    let email: String
}
