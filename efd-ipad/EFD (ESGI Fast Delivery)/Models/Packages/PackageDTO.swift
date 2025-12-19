//
//  Packages.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

enum PackageStatusDTO: String, Codable {
    case CREATED, ASSIGNED, OUT_FOR_DELIVERY, DELIVERED, VALIDATED, FAILED, CANCELED
}

struct PackageDTO: Codable, Identifiable {
    let id: String
    let trackingId: String
    let status: PackageStatusDTO
    let weight: AnyCodableDouble?
    let pickupAddress: AddressDTO
    let deliveryAddress: AddressDTO
}
