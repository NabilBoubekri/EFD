//
//  PackageStatus.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation
import SwiftUI

enum PackageStatus: String, Decodable, Identifiable, CaseIterable {
    case pending = "PENDING"
    case assigned = "ASSIGNED"
    case created = "CREATED"
    case outForDelivery = "OUT_FOR_DELIVERY"
    case delivered = "DELIVERED"
    case cancelled = "CANCELLED"
    
    
    //
    
    var id: String {rawValue}

    var label: String {
        switch self {
        case .pending: return "En attente"
        case .assigned: return "Attribué"
        case .created: return "Créé"
        case .outForDelivery: return "En cours de livraison"
        case .delivered: return "Livré"
        case .cancelled: return "Annulé"
        }
    }

    var color: String {
        switch self {
        case .pending: return "gray"
        case .assigned: return "pink"
        case .created: return "purple"
        case .outForDelivery: return "blue"
        case .delivered: return "green"
        case .cancelled: return "red"
        }
    }
}
