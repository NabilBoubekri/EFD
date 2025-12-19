//
//  Address.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation

struct Address: Decodable {
    let id: String
    let street: String
    let city: String
    let postalCode: String
    let country: String
    let lat: String?
    let lng: String?
}
