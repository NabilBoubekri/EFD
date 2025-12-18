//
//  Package.swift
//  efd-client
//
//  Created by Nabil Boubekri on 01/12/2025.
//

import Foundation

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
    let tourStop: TourStopLite?
}

struct CreatePackageRequest: Encodable {
    let pickupAddress: CreateAddressPayload
    let deliveryAddress: CreateAddressPayload
    let weight: Double
}

struct TourStopLite: Codable {
    let id: String
    let sequence: Int
    let completedAt: Date?
    let tour: TourLite
}

struct TourLite: Codable {
    let id: String
    let status: TourStatus
    let stops: [TourStopInTour]
}

struct TourStopInTour: Codable {
    let id: String
    let sequence: Int
    let completedAt: Date?
    let package: PackageInStop
}

struct PackageInStop: Codable {
    let trackingId: String
    let deliveryAddress: Address
}

struct UpdateAddressPayload: Encodable {
    let street: String
    let city: String
    let postalCode: String
    let country: String
}

struct UpdatePackageRequest: Encodable {
    let pickupAddress: UpdateAddressPayload
    let deliveryAddress: UpdateAddressPayload
    let weight: Double
}

enum TourStatus: String, Codable {
    case planned = "PLANNED"
    case inProgress = "IN_PROGRESS"
    case completed = "COMPLETED"
    case canceled = "CANCELED"
}
