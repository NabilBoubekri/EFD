//
//  TourStopDTO.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

struct TourStopDTO: Codable, Identifiable {
    let id: String
    let sequence: Int
    let plannedEta: Date?
    let completedAt: Date?
    let package: PackageDTO
    let proof: ProofOfDeliveryDTO?
}
