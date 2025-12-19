//
//  ProofOfDeliveryDTO.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

struct ProofOfDeliveryDTO: Codable, Identifiable {
    let id: String
    let photoUrl: String
    let takenAt: Date
    let gpsLat: AnyCodableDouble?
    let gpsLng: AnyCodableDouble?
    let notes: String?

    var coordinate: (lat: Double, lng: Double)? {
        guard let la = gpsLat?.value, let lo = gpsLng?.value else { return nil }
        return (la, lo)
    }
}
