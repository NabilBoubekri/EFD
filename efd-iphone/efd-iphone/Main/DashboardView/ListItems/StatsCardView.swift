//
//  StatsCardView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//


import SwiftUI

struct StatsCardView: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.black)
                    
                    Text(value)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                    
                    Text(subtitle)
                        .font(.caption2)
                        .foregroundColor(.black)
                }
                
                Spacer()
                
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(color)
                    .padding(8)
                    .background(Color(.darkGray))
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color(.systemGray))  // gris foncé
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.05), lineWidth: 1)
        )
    }
}

#Preview {
    StatsCardView(
        title: "TOTAL",
        value: "12",
        subtitle: "Livraisons",
        icon: "shippingbox",
        color: .gray
    )
    .padding()
    .background(Color.black)
}
