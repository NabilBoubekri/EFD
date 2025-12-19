//
//  CreateTourView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import SwiftUI

struct CreateTourView: View {
    let dayISO: String
    @ObservedObject var vm: TourneeViewModel

    @Environment(\.dismiss) private var dismiss

    @State private var selectedCourierId: String?
    @State private var selectedPackageIds: Set<String> = []
    @State private var isSubmitting = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                Text("Créer une tournée")
                    .font(.title.bold())
                    .foregroundColor(.white)

                Text("Date: \(dayISO)")
                    .foregroundColor(.gray)

                courierPicker

                Text("Colis disponibles (CREATED)")
                    .foregroundColor(.white)
                    .font(.headline)

                List {
                    ForEach(vm.availablePackages) { p in
                        Button {
                            toggle(p.id)
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(p.trackingId)
                                        .foregroundColor(.white)
                                    Text(p.deliveryAddress.formatted)
                                        .foregroundColor(.gray)
                                        .font(.caption)
                                }
                                Spacer()
                                Image(systemName: selectedPackageIds.contains(p.id) ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(selectedPackageIds.contains(p.id) ? .green : .gray)
                            }
                        }
                        .listRowBackground(Color.white.opacity(0.05))
                    }
                }
                .scrollContentBackground(.hidden)

                HStack {
                    Button("Annuler", role: .cancel) { dismiss() }
                        .foregroundColor(.white.opacity(0.8))

                    Spacer()

                    Button {
                        Task { await submit() }
                    } label: {
                        HStack {
                            if isSubmitting { ProgressView().tint(.white) }
                            Text("Créer")
                                .fontWeight(.semibold)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(selectedPackageIds.isEmpty ? Color.gray.opacity(0.4) : Color.blue)
                        .cornerRadius(10)
                    }
                    .disabled(selectedPackageIds.isEmpty || isSubmitting)
                    .foregroundColor(.white)
                }
            }
            .padding(20)
        }
        .task {
            await vm.loadCreatedPackages()
            await vm.loadCouriers()
        }
    }

    private var courierPicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Assigner (optionnel)")
                .foregroundColor(.white)
                .font(.headline)

            Picker("Livreur", selection: Binding(
                get: { selectedCourierId ?? "" },
                set: { selectedCourierId = $0.isEmpty ? nil : $0 }
            )) {
                Text("Non assigné").tag("")
                ForEach(vm.couriers, id: \.id) { c in
                    Text(c.email).tag(c.id)
                }
            }
            .pickerStyle(.menu)
            .tint(.white)
        }
    }

    private func toggle(_ id: String) {
        if selectedPackageIds.contains(id) {
            selectedPackageIds.remove(id)
        } else {
            selectedPackageIds.insert(id)
        }
    }

    private func submit() async {
        isSubmitting = true
        defer { isSubmitting = false }

        let ok = await vm.createTour(
            dayISO: dayISO,
            courierId: selectedCourierId,
            packageIds: Array(selectedPackageIds)
        )

        if ok { dismiss() }
    }
}
