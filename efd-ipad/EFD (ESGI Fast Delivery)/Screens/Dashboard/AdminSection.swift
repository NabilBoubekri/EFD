//
//  AdminSection.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import Foundation

enum AdminSection: String, Identifiable, CaseIterable {
    case dashboard
    case deliveries
    case livreurs
    case planning
    case tournee
    case map

    var id: String { rawValue }
}
