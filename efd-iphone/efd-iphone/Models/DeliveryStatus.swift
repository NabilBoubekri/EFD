//
//  DeliveryStatus.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import SwiftUI
import Foundation

enum DeliveryStatus: String, CaseIterable {
    case pending = "PENDING"
    case inProgress = "IN_PROGRESS"
    case delivered = "DELIVERED"
    case failed = "FAILED"
    case validated = "VALIDATED"

    var localizedLabel: String {
        switch self {
        case .pending:
            return "En attente"
        case .inProgress:
            return "En cours"
        case .delivered:
            return "Livré"
        case .failed:
            return "Échec"
        case .validated:
            return "Validé"
        }
    }

    var color: Color {
        switch self {
        case .pending: return .gray
        case .inProgress: return .blue
        case .delivered: return .green
        case .failed: return .red
        case .validated: return .purple
        }
    }

    var icon: String {
        switch self {
        case .pending: return "clock"
        case .inProgress: return "shippingbox"
        case .delivered: return "checkmark.circle"
        case .failed: return "xmark.circle"
        case .validated: return "checkmark.seal"
        }
    }

    /// Mapping API → iOS
    static func from(apiStatus: String) -> DeliveryStatus {
        DeliveryStatus(rawValue: apiStatus) ?? .pending
    }
}
