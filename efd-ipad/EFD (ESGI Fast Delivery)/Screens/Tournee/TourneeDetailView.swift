//
//  TourneeDetailView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import SwiftUI

struct TourneeDetailView: View {
    let tour: TourDTO
    let dayISO: String
    @ObservedObject var vm: TourneeViewModel

    @State private var showAssign = false
    @State private var showMap = false
    @State private var showDeleteConfirm = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                header

                let cols = [
                    GridItem(.flexible(), spacing: 12),
                    GridItem(.flexible(), spacing: 12)
                ]

                LazyVGrid(columns: cols, spacing: 12) {

                    Button { showAssign = true } label: {
                        actionPill("Assigner", "person.badge.plus", bg: .blue)
                    }

                    Button(role: .destructive) {
                        Task { await vm.unassign(tourId: tour.id, dayISO: dayISO) }
                    } label: {
                        actionPill("Désassigner", "person.fill.xmark", bg: .red.opacity(0.9))
                    }

                    Button { showMap = true } label: {
                        actionPill("Carte", "map", bg: Color.white.opacity(0.08))
                    }

                    Button(role: .destructive) { showDeleteConfirm = true } label: {
                        actionPill("Supprimer", "trash", bg: .red.opacity(0.9))
                    }
                }

                Text("Stops")
                    .foregroundColor(.white)
                    .font(.headline)

                List {
                    ForEach(tour.stops.sorted(by: { $0.sequence < $1.sequence })) { stop in
                        stopRow(stop)
                            .listRowBackground(Color.white.opacity(0.05))
                    }
                }
                .scrollContentBackground(.hidden)

                Spacer()
            }
            .padding(20)
        }
        .sheet(isPresented: $showAssign) {
            AssignCourierSheet(
                couriers: vm.couriers,
                currentCourierId: tour.courier?.id,
                onSelect: { courierId in
                    Task { await vm.assign(tourId: tour.id, courierId: courierId, dayISO: dayISO) }
                    showAssign = false
                }
            )
            .preferredColorScheme(.dark)
        }
        .sheet(isPresented: $showMap) {
            AdminMapTourView(tour: tour)
                .preferredColorScheme(.dark)
        }
        .alert("Supprimer la tournée ?", isPresented: $showDeleteConfirm) {
            Button("Supprimer", role: .destructive) {
                Task { await vm.deleteTour(tourId: tour.id, dayISO: dayISO) }
            }
            Button("Annuler", role: .cancel) {}
        } message: {
            Text("Les colis de cette tournée repasseront en statut CREATED.")
        }
    }
    

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Tour #\(tour.id.prefix(8))")
                .font(.title.bold())
                .foregroundColor(.white)

            Text("Status: \(tour.status.rawValue)")
                .foregroundColor(.gray)

            Text("Livreur: \(tour.courier?.email ?? "Non assigné")")
                .foregroundColor(.gray)
        }
    }

    private func stopRow(_ stop: TourStopDTO) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("#\(stop.sequence) • \(stop.package.trackingId)")
                    .foregroundColor(.white)
                    .font(.headline)
                Spacer()
                Text(stop.completedAt != nil ? "LIVRÉ" : "À LIVRER")
                    .foregroundColor(stop.completedAt != nil ? .green : .gray)
                    .font(.caption)
            }
            Text(stop.package.deliveryAddress.formatted)
                .foregroundColor(.gray)
                .font(.subheadline)
        }
        .padding(.vertical, 6)
    }
    
    private func actionPill(_ title: String, _ systemImage: String, bg: Color) -> some View {
        Label(title, systemImage: systemImage)
            .lineLimit(1)
            .minimumScaleFactor(0.85)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(bg)
            .cornerRadius(10)
            .foregroundColor(.white)
    }
}

private struct AssignCourierSheet: View {
    let couriers: [User]
    let currentCourierId: String?
    let onSelect: (String) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 12) {
                Text("Assigner un livreur")
                    .font(.title2.bold())
                    .foregroundColor(.white)

                List {
                    ForEach(couriers, id: \.id) { c in
                        Button {
                            onSelect(c.id)
                            dismiss()
                        } label: {
                            HStack {
                                Text(c.email).foregroundColor(.white)
                                Spacer()
                                if c.id == currentCourierId {
                                    Image(systemName: "checkmark.circle.fill").foregroundColor(.green)
                                }
                            }
                        }
                        .listRowBackground(Color.white.opacity(0.05))
                    }
                }
                .scrollContentBackground(.hidden)

                Button("Fermer", role: .cancel) { dismiss() }
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding(16)
        }
    }
}
