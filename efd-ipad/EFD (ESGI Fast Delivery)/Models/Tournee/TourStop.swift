//
//  TourStop.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation

struct TourStop: Decodable {
    let id: String
    let sequence: Int
    let plannedEta: Date?
    let completedAt: Date?
    let tour: Tour?
}
