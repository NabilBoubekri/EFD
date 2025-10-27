//
//  MockData.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import Foundation

class MockData {
    static let deliveries: [Delivery] = [
        Delivery(
            packageNumber: "COL-2024-001",
            customerName: "Martin Dubois",
            address: "12 Rue de la République",
            city: "Paris",
            postalCode: "75001",
            scheduledDate: Date().addingTimeInterval(3600), // +1h
            status: .inProgress,
            estimatedDuration: 1800, // 30min
            priority: .high
        ),
        Delivery(
            packageNumber: "COL-2024-002",
            customerName: "Sophie Laurent",
            address: "45 Avenue des Champs-Élysées",
            city: "Paris",
            postalCode: "75008",
            scheduledDate: Date().addingTimeInterval(7200), // +2h
            status: .pending,
            estimatedDuration: 2400, // 40min
            priority: .medium
        ),
        Delivery(
            packageNumber: "COL-2024-003",
            customerName: "Pierre Moreau",
            address: "8 Rue du Commerce",
            city: "Lyon",
            postalCode: "69002",
            scheduledDate: Date().addingTimeInterval(10800), // +3h
            status: .pending,
            estimatedDuration: 2700, // 45min
            priority: .low
        ),
        Delivery(
            packageNumber: "COL-2024-004",
            customerName: "Émilie Petit",
            address: "23 Boulevard Saint-Germain",
            city: "Paris",
            postalCode: "75005",
            scheduledDate: Date().addingTimeInterval(-3600), // -1h (en retard)
            status: .failed,
            estimatedDuration: 2100, // 35min
            priority: .urgent
        ),
        Delivery(
            packageNumber: "COL-2024-005",
            customerName: "Thomas Renault",
            address: "67 Rue de Rivoli",
            city: "Paris",
            postalCode: "75004",
            scheduledDate: Date().addingTimeInterval(14400), // +4h
            status: .pending,
            estimatedDuration: 1800, // 30min
            priority: .medium
        )
    ]
    
    static var todaysStats: (total: Int, completed: Int, pending: Int) {
        let total = deliveries.count
        let completed = deliveries.filter { $0.status == .delivered || $0.status == .validated }.count
        let pending = deliveries.filter { $0.status == .pending || $0.status == .inProgress }.count
        
        return (total, completed, pending)
    }
}