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
            latitude: 48.8592,
            longitude: 2.3417,
            scheduledDate: Date().addingTimeInterval(3600),
            status: .inProgress,
            estimatedDuration: 1800,
            priority: .high
        ),
        Delivery(
            packageNumber: "COL-2024-002",
            customerName: "Sophie Laurent",
            address: "45 Avenue des Champs-Élysées",
            city: "Paris",
            postalCode: "75008",
            latitude: 48.8698,
            longitude: 2.3073,
            scheduledDate: Date().addingTimeInterval(7200),
            status: .pending,
            estimatedDuration: 2400,
            priority: .medium
        ),
        Delivery(
            packageNumber: "COL-2024-003",
            customerName: "Pierre Moreau",
            address: "8 Rue du Commerce",
            city: "Lyon",
            postalCode: "69002",
            latitude: 45.7484,
            longitude: 4.8357,
            scheduledDate: Date().addingTimeInterval(10800),
            status: .pending,
            estimatedDuration: 2700,
            priority: .low
        ),
        Delivery(
            packageNumber: "COL-2024-004",
            customerName: "Émilie Petit",
            address: "23 Boulevard Saint-Germain",
            city: "Paris",
            postalCode: "75005",
            latitude: 48.8512,
            longitude: 2.3470,
            scheduledDate: Date().addingTimeInterval(-3600),
            status: .failed,
            estimatedDuration: 2100,
            priority: .urgent
        ),
        Delivery(
            packageNumber: "COL-2024-005",
            customerName: "Thomas Renault",
            address: "67 Rue de Rivoli",
            city: "Paris",
            postalCode: "75004",
            latitude: 48.8556,
            longitude: 2.3600,
            scheduledDate: Date().addingTimeInterval(14400),
            status: .pending,
            estimatedDuration: 1800,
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
