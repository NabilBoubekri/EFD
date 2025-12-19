//
//  TourneeListView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

struct TourneeListView: View {
    @StateObject private var vm = TourneeViewModel()

    @State private var selectedDay = Date()
    @State private var showCreate = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                header

                List {
                    ForEach(vm.tours) { tour in
                        NavigationLink {
                            TourneeDetailView(tour: tour, dayISO: dayISO, vm: vm)
                                .preferredColorScheme(.dark)
                        } label: {
                            tourRow(tour)
                        }
                        .listRowBackground(Color.white.opacity(0.05))
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .padding(24)
        }
        .task {
            await vm.loadTours(forDay: dayISO)
            await vm.loadCouriers()
        }
        .sheet(isPresented: $showCreate) {
            CreateTourView(dayISO: dayISO, vm: vm)
                .preferredColorScheme(.dark)
        }
        .alert("Erreur", isPresented: Binding(
            get: { vm.errorMessage != nil },
            set: { if !$0 { vm.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(vm.errorMessage ?? "")
        }
    }

    private var header: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Tournées")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Créer et assigner des tournées")
                    .foregroundColor(.gray)
            }

            Spacer()

            DatePicker("", selection: $selectedDay, displayedComponents: .date)
                .labelsHidden()
                .datePickerStyle(.compact)
                .tint(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.12))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.white.opacity(0.18), lineWidth: 1)
                )
                .cornerRadius(10)
                .onChange(of: selectedDay) { _, _ in
                    Task { await vm.loadTours(forDay: dayISO) }
                }

            Button {
                showCreate = true
            } label: {
                Label("Créer", systemImage: "plus")
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .foregroundColor(.white)
        }
    }

    private func tourRow(_ tour: TourDTO) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Tour #\(tour.id.prefix(6))")
                    .foregroundColor(.white)
                    .font(.headline)

                Spacer()

                Text(tour.status.rawValue)
                    .foregroundColor(.gray)
                    .font(.caption)
            }

            HStack(spacing: 12) {
                Text("Stops: \(tour.stops.count)")
                    .foregroundColor(.gray)
                    .font(.subheadline)

                Text("Livreur: \(tour.courier?.email ?? "Non assigné")")
                    .foregroundColor(.gray)
                    .font(.subheadline)
            }
        }
        .padding(.vertical, 6)
    }

    private var dayISO: String {
        // YYYY-MM-DD
        let f = DateFormatter()
        f.calendar = Calendar(identifier: .gregorian)
        f.locale = Locale(identifier: "en_US_POSIX")
        f.timeZone = TimeZone(secondsFromGMT: 0)
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: selectedDay)
    }
}
