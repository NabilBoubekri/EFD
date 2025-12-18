//
//  Extensions.swift
//  efd-client
//
//  Created by Nabil Boubekri on 14/12/2025.
//

extension PackageStatus {
    var displayName: String {
        switch self {
        case .created: return "Créé"
        case .assigned: return "Assigné"
        case .outForDelivery: return "En livraison"
        case .delivered: return "Livré"
        case .failed: return "Échec de livraison"
        case .canceled: return "Annulé"
        }
    }
}
