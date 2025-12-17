//
//  DeliveryListItemView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//

import SwiftUI

struct DeliveryListItemView: View {
    let delivery: Delivery
    
    var body: some View {
    
        NavigationLink(destination: DeliveryDetailView(delivery: delivery)) {
            VStack(alignment: .leading, spacing: 12) {
                
                // HEADER
                HStack {
                    VStack(alignment: .leading) {
                        Text("Colis #\(delivery.packageNumber)")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        
                        Text(delivery.customerName)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Text(delivery.priority.rawValue)
                        .font(.caption2)
                        .fontWeight(.medium)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(delivery.priority.color.opacity(0.2))
                        .foregroundColor(delivery.priority.color)
                        .cornerRadius(6)
                }
                
                // ADRESSE
                VStack(alignment: .leading, spacing: 4) {
                    Label {
                        Text(delivery.address)
                            .font(.caption)
                            .foregroundColor(.black)
                    } icon: {
                        Image(systemName: "mappin.circle")
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                    
                    Text("\(delivery.postalCode) \(delivery.city)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                // FOOTER
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: delivery.status.icon)
                            .font(.caption2)
                            .foregroundColor(delivery.status.color)
                        
                        Text(delivery.status.rawValue)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(delivery.status.color)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(delivery.status.color.opacity(0.1))
                    .cornerRadius(6)
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 2) {
                        Text(delivery.formattedDate)
                            .font(.caption2)
                            .foregroundColor(.gray)
                        
                        Text(delivery.timeRemaining)
                            .font(.caption2)
                            .fontWeight(.medium)
                            .foregroundColor(
                                delivery.timeRemaining == "En retard" ? .red : .white
                            )
                    }
                }
            }
            .padding()
            .background(Color(.systemGray)) // gris foncé
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.05), lineWidth: 1)
            )
        }
    }
}

#Preview {
    DeliveryListItemView(delivery: MockData.deliveries[0])
        .padding()
        .background(Color.black)
}
