//
//  Delivery.swift
//  efd-client
//
//  Created by Nabil Boubekri on 01/12/2025.
//

struct ProofOfDelivery: Codable {
    let id: String
    let packageId: String
    let photoUrl: String
    let takenAt: String
    let gpsLat: Double?
    let gpsLng: Double?
    let notes: String?
}
