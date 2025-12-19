//
//  UserDetailView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//
import SwiftUI

struct UserDetailView: View {

    let user: User

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 32) {

                    // MARK: - Header card
                    VStack(spacing: 20) {

                        ZStack {
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.white.opacity(0.08))
                                .shadow(color: .black.opacity(0.6),
                                        radius: 20, x: 0, y: 10)

                            Image(systemName: iconName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 70, height: 70)
                                .foregroundColor(roleColor)
                        }
                        .frame(width: 150, height: 150)

                        Text(user.email)
                            .font(.title2.bold())
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)

                        roleBadge
                    }

                    // MARK: - Infos
                    infoCard {
                        infoRow(title: "Email", value: user.email)
                        infoRow(title: "Rôle", value: user.role.label)
                    }

                    // MARK: - Actions (UI only)
                    actionsCard

                }
                .padding(40)
            }
        }
        .navigationTitle("Utilisateur")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Components

    private var roleBadge: some View {
        Text(user.role.label)
            .font(.caption.bold())
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(roleColor.opacity(0.25))
            .foregroundColor(roleColor)
            .cornerRadius(12)
    }

    private func infoCard(@ViewBuilder content: () -> some View) -> some View {
        VStack(spacing: 16, content: content)
            .padding(24)
            .frame(maxWidth: .infinity)
            .background(Color.white.opacity(0.05))
            .cornerRadius(20)
    }

    private func infoRow(title: String, value: String) -> some View {
        VStack(spacing: 6) {
            Text(title.uppercased())
                .font(.caption)
                .foregroundColor(.gray)

            Text(value)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
        }
    }

    private var actionsCard: some View {
        VStack(spacing: 16) {

            Text("Actions")
                .font(.headline)
                .foregroundColor(.white)

            HStack(spacing: 16) {

                actionButton(
                    title: "Changer rôle",
                    icon: "arrow.triangle.2.circlepath"
                )

                actionButton(
                    title: "Bloquer",
                    icon: "hand.raised.fill",
                    destructive: true
                )
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.05))
        .cornerRadius(20)
    }

    private func actionButton(
        title: String,
        icon: String,
        destructive: Bool = false
    ) -> some View {
        Button {} label: {
            Label(title, systemImage: icon)
                .font(.subheadline.bold())
                .foregroundColor(destructive ? .red : .white)
                .padding(.horizontal, 22)
                .padding(.vertical, 14)
                .background(Color.white.opacity(0.08))
                .cornerRadius(16)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Helpers

    private var roleColor: Color {
        switch user.role {
        case .admin: return .blue
        case .courier: return .green
        case .client: return .gray
        }
    }

    private var iconName: String {
        switch user.role {
        case .admin:
            return "person.crop.circle.badge.checkmark"
        case .courier:
            return "figure.walk"
        case .client:
            return "person"
        }
    }
}


#Preview("User Detail – Admin") {
    UserDetailView(
        user: User(
            id: "1",
            email: "admin@efd.com",
            role: .admin,
            createdAt: Date(),
            updatedAt: Date()
        )
    )
    .preferredColorScheme(.dark)
}


