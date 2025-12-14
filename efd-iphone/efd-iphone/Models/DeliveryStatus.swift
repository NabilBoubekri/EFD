//
//  DeliveryStatus.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import Foundation
import SwiftUI

enum DeliveryStatus: String, CaseIterable {
    case pending = "En attente"
    case inProgress = "En cours"
    case delivered = "Livré"
    case failed = "Échec"
    case validated = "Validé"
    
    var color: Color {
        switch self {
        case .pending:
            return .gray
        case .inProgress:
            return .blue
        case .delivered:
            return .green
        case .failed:
            return .red
        case .validated:
            return .black
        }
    }
    
    var icon: String {
        switch self {
        case .pending:
            return "clock"
        case .inProgress:
            return "shippingbox"
        case .delivered:
            return "checkmark.circle"
        case .failed:
            return "xmark.circle"
        case .validated:
            return "checkmark.seal"
        }
    }
}

extension DeliveryStatus {
    var localizedLabel: String {
        switch self {
        case .pending: return "filter_pending".localized
        case .inProgress: return "filter_in_progress".localized
        case .delivered: return "filter_delivered".localized
        case .failed: return "filter_failed".localized
        case .validated: return "filter_validated".localized
        }
    }
}
