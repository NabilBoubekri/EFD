//
//  UserCardView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//

import SwiftUI

struct UserCardView: View {

    let user: User

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text(user.email)
                .font(.headline)
                .foregroundColor(.white)

            Text(user.role.label)
                .font(.caption)
                .foregroundColor(roleColor)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.06))
        )
    }

    private var roleColor: Color {
        switch user.role {
        case .admin: return .blue
        case .courier: return .green
        case .client: return .gray
        }
    }
}
