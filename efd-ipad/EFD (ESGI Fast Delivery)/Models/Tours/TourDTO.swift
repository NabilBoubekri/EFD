//
//  TourDTO.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

enum TourStatusDTO: String, Codable {
    case PLANNED, IN_PROGRESS, COMPLETED, CANCELED
}

struct TourDTO: Codable, Identifiable {
    let id: String
    let date: Date
    let status: TourStatusDTO
    let assignedAt: Date?
    let courier: User?
    let stops: [TourStopDTO]
}
