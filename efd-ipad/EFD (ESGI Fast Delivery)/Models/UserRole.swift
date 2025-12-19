//
//  UserRole.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation

enum UserRole: String, Decodable, Encodable {
    case admin = "ADMIN"
    case courier = "COURIER"
    case client = "CLIENT"

    var label: String {
        switch self {
        case .admin: return "Administrateur"
        case .courier: return "Livreur"
        case .client: return "Client"
        }
    }

    var color: String {
        switch self {
        case .admin: return "blue"
        case .courier: return "green"
        case .client: return "gray"
        }
    }
}
