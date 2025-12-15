//
//  DashboardHeaderView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 15/12/2025.
//


import SwiftUI

struct DashboardHeaderView: View {
    let email: String
    let role: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Bonjour")
                .font(.caption)
                .foregroundColor(.gray)

            Text(email)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.white)

            Text(role.uppercased())
                .font(.caption2)
                .foregroundColor(.gray)

            Text(Date().formatted(date: .complete, time: .omitted))
                .font(.caption2)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
