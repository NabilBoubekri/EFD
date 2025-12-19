//
//  User.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation


struct User: Identifiable, Decodable, Encodable {
    let id: String
    let email: String
    let role: UserRole
    let createdAt: Date?
    let updatedAt: Date?
}
