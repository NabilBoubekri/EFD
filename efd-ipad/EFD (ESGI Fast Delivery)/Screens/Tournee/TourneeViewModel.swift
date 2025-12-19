//
//  TourneeViewModel.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation
import Combine

@MainActor
final class TourneeViewModel: ObservableObject {
    @Published var tours: [TourDTO] = []
    @Published var couriers: [User] = []
    @Published var availablePackages: [PackageDTO] = []

    @Published var isLoading = false
    @Published var errorMessage: String?

    func loadTours(forDay dayISO: String) async {
        isLoading = true
        defer { isLoading = false }
        do {
            tours = try await ToursService.shared.getTours(date: dayISO)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadCouriers() async {
        do { couriers = try await CouriersService.shared.getCouriers() }
        catch { errorMessage = error.localizedDescription }
    }

    func loadCreatedPackages() async {
        do { availablePackages = try await PackageService.shared.getPackages(status: "CREATED") }
        catch { errorMessage = error.localizedDescription }
    }

    func createTour(dayISO: String, courierId: String?, packageIds: [String]) async -> Bool {
        isLoading = true
        defer { isLoading = false }
        do {
            _ = try await ToursService.shared.createTour(dateISO: dayISO, courierId: courierId, packageIds: packageIds)
            await loadTours(forDay: dayISO)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }

    func assign(tourId: String, courierId: String, dayISO: String) async {
        do {
            _ = try await ToursService.shared.assignTour(tourId: tourId, courierId: courierId)
            await loadTours(forDay: dayISO)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func unassign(tourId: String, dayISO: String) async {
        do {
            _ = try await ToursService.shared.unassignTour(tourId: tourId)
            await loadTours(forDay: dayISO)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func deleteTour(tourId: String, dayISO: String) async {
        isLoading = true
        defer { isLoading = false }
        do {
            try await ToursService.shared.deleteTour(tourId: tourId)
            await loadTours(forDay: dayISO)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

}
