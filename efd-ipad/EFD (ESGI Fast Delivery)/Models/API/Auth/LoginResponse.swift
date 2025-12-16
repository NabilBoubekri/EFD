//
//  LoginResponse.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 16/12/2025.
//


struct LoginResponse: Codable {
    let access_token: String
    let refresh_token: String
    let user: User
}
