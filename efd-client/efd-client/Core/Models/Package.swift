//
//  Package.swift
//  efd-client
//
//  Created by Nabil Boubekri on 01/12/2025.
//

enum PackageStatus: String, Codable {
    case created = "CREATED"
    case assigned = "ASSIGNED"
    case outForDelivery = "OUT_FOR_DELIVERY"
    case delivered = "DELIVERED"
    case failed = "FAILED"
    case canceled = "CANCELED"
}

struct Package: Codable, Identifiable {
    let id: String
    let trackingId: String
    let status: PackageStatus
    let pickupAddress: Address
    let deliveryAddress: Address
    let createdAt: String
    let updatedAt: String
    let proof: ProofOfDelivery?
}

struct CreatePackageRequest: Encodable {
    let pickupAddress: CreateAddressPayload
    let deliveryAddress: CreateAddressPayload
    let weight: Double
}
