//
//  Delivery.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import Foundation
import SwiftUICore
import CoreLocation

struct Delivery: Identifiable {
    let id = UUID()
    let packageNumber: String
    let customerName: String
    let address: String
    let city: String
    let postalCode: String
    let latitude: Double
    let longitude: Double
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
        
        if difference <= 0 { return "En retard" }
        
        let hours = Int(difference) / 3600
        let minutes = Int(difference) / 60 % 60
        
        return hours > 0 ? "\(hours)h\(minutes)m" : "\(minutes)min"
    }
    
    /// Distance en mètres entre la position du livreur et la destination
    func distance(from location: CLLocation) -> CLLocationDistance {
        let destination = CLLocation(latitude: latitude, longitude: longitude)
        return location.distance(from: destination)
    }
}


enum Priority: String, CaseIterable {
    case low
    case medium
    case high
    case urgent

    var label: String {
        switch self {
        case .low: return "priority_low".localized
        case .medium: return "priority_medium".localized
        case .high: return "priority_high".localized
        case .urgent: return "priority_urgent".localized
        }
    }

    var color: Color {
        switch self {
        case .low: return .green
        case .medium: return .blue
        case .high: return .orange
        case .urgent: return .red
        }
    }
}


extension Delivery {
    init(from dto: PackageDTO) {
        self.packageNumber = dto.trackingId
        self.customerName = "Client"
        self.address = dto.deliveryAddress.street
        self.city = dto.deliveryAddress.city
        self.postalCode = dto.deliveryAddress.postalCode
        self.latitude = dto.deliveryAddress.lat ?? 0
        self.longitude = dto.deliveryAddress.lng ?? 0
        self.scheduledDate = Date()
        self.status = DeliveryStatus.from(apiStatus: dto.status)
        self.estimatedDuration = 1800
        self.priority = .medium
    }
}
