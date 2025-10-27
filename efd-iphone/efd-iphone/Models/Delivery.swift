//
//  Delivery.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import Foundation
import SwiftUICore

struct Delivery: Identifiable {
    let id = UUID()
    let packageNumber: String
    let customerName: String
    let address: String
    let city: String
    let postalCode: String
    let scheduledDate: Date
    let status: DeliveryStatus
    let estimatedDuration: TimeInterval
    let priority: Priority
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "fr_FR")
        return formatter.string(from: scheduledDate)
    }
    
    var timeRemaining: String {
        let now = Date()
        let difference = scheduledDate.timeIntervalSince(now)
        
        if difference <= 0 {
            return "En retard"
        }
        
        let hours = Int(difference) / 3600
        let minutes = Int(difference) / 60 % 60
        
        if hours > 0 {
            return "\(hours)h\(minutes)m"
        } else {
            return "\(minutes)min"
        }
    }
}

enum Priority: String {
    case low = "Basse"
    case medium = "Moyenne"
    case high = "Haute"
    case urgent = "Urgent"
    
    var color: Color {
        switch self {
        case .low:
            return .green
        case .medium:
            return .blue
        case .high:
            return .orange
        case .urgent:
            return .red
        }
    }
}


