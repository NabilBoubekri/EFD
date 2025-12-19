//
//  Package.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//

import Foundation

// MARK: - Package
struct Package: Identifiable, Decodable {
    let id: String
    let trackingId: String
    let status: PackageStatus
    let weight: String?
    let clientId: String?
    let createdAt: Date
    let updatedAt: Date

    let deliveryAddress: Address?
    let tourStop: TourStop?
}
