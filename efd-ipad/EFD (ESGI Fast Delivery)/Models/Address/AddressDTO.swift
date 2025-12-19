//
//  AddressDTO.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

struct AddressDTO: Codable, Identifiable {
    let id: String
    let street: String
    let city: String
    let postalCode: String
    let country: String
    let lat: AnyCodableDouble?
    let lng: AnyCodableDouble?

    var coordinate: (lat: Double, lng: Double)? {
        guard let la = lat?.value, let lo = lng?.value else { return nil }
        return (la, lo)
    }

    var formatted: String {
        "\(street), \(postalCode) \(city), \(country)"
    }
    
    var geocodeKey: String {
        "\(street), \(postalCode) \(city), \(country)"
    }
}
