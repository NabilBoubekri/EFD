//
//  Address.swift
//  efd-client
//
//  Created by Nabil Boubekri on 01/12/2025.
//

struct Address: Codable, Identifiable {
    let id: String
    let street: String
    let city: String
    let postalCode: String
    let country: String
    let lat: Double?
    let lng: Double?
}

struct CreateAddressPayload: Encodable {
    let street: String
    let city: String
    let postalCode: String
    let country: String
}
