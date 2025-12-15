//
//  DeliveryCardView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 15/12/2025.
//


import SwiftUI

struct DeliveryCardView: View {
    let delivery: Delivery

    var body: some View {
        HStack(spacing: 12) {

            // STATUS BAR
            Rectangle()
                .fill(delivery.status.color)
                .frame(width: 4)
                .cornerRadius(2)

            VStack(alignment: .leading, spacing: 6) {

                HStack {
                    Text(delivery.packageNumber)
                        .font(.headline)
                        .foregroundColor(.white)

                    Spacer()

                    Image(systemName: delivery.status.icon)
                        .foregroundColor(delivery.status.color)
                }

                Text("\(delivery.address), \(delivery.city)")
                    .font(.caption)
                    .foregroundColor(.gray)

                HStack(spacing: 12) {
                    Label(delivery.status.rawValue, systemImage: "clock")
                        .font(.caption2)
                        .foregroundColor(delivery.status.color)

                    Spacer()

                    Text(delivery.timeRemaining)
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            .padding(.vertical, 12)
            .padding(.trailing, 12)
        }
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(red: 30/255, green: 30/255, blue: 34/255))
        )
    }
}
