//
//  MyPackagesView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 07/12/2025.
//

import SwiftUI

struct MyPackagesView: View {
    @StateObject private var vm = MyPackagesViewModel()
    @State private var isPresentingNewPackage = false
    
    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoading && vm.packages.isEmpty {
                    ProgressView("Chargement des colis…")
                } else if vm.packages.isEmpty {
                    VStack(spacing: 8) {
                        Text("Aucun colis")
                            .font(.headline)
                        Text("Créez un nouveau colis depuis le bouton “+”.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(vm.packages) { pkg in
                            NavigationLink {
                                PackageDetailView(package: pkg)
                            } label: {
                                PackageRowView(package: pkg)
                            }
                        }
                        .onDelete { offsets in
                            Task { await vm.delete(at: offsets) }
                        }
                    }
                    .refreshable {
                        await vm.loadPackages()
                    }
                }
            }
            .navigationTitle("Mes colis")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isPresentingNewPackage = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .task {
                await vm.loadPackages()
            }
            .sheet(isPresented: $isPresentingNewPackage) {
                NewPackageView { created in
                    vm.packages.insert(created, at: 0)
                    // Task { await vm.loadPackages() }
                }
            }
        }
    }
}


struct PackageRowView: View {
    let package: Package
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Tracking: \(package.trackingId)")
                .font(.headline)
            
            Text("Statut : \(package.status.displayName)")
                .font(.subheadline)
            
            Text("Destination : \(package.deliveryAddress.city)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

struct PackageDetailView: View {
    @State private var package: Package
    @State private var isEditing = false
    @State private var showQRCode = false

    
    init(package: Package) {
        _package = State(initialValue: package)
    }
    
    var body: some View {
        Form {
            Section("Informations") {
                Text("Tracking ID : \(package.trackingId)")
                Text("Statut : \(package.status.displayName)")
                Text("Créé le : \(package.createdAt)")
            }
            .textSelection(.enabled)
            
            Section("Adresse d'envoi") {
                Text(package.pickupAddress.street)
                Text("\(package.pickupAddress.postalCode) \(package.pickupAddress.city)")
                Text(package.pickupAddress.country)
            }
            
            Section("Adresse de livraison") {
                Text(package.deliveryAddress.street)
                Text("\(package.deliveryAddress.postalCode) \(package.deliveryAddress.city)")
                Text(package.deliveryAddress.country)
            }
            
            if let proof = package.proof {
                Section("Preuve de livraison") {
                    Text("Photo : \(proof.photoUrl)")
                    if let notes = proof.notes {
                        Text("Notes : \(notes)")
                    }
                }
            }
        }
        .navigationTitle("Détail du colis")
        .toolbar {
            if package.status == .created {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Modifier") {
                        isEditing = true
                    }
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showQRCode = true
                } label: {
                    Image(systemName: "qrcode")
                }
            }
        }
        .sheet(isPresented: $isEditing) {
            NavigationStack {
                EditPackageView(package: package) { updated in
                    self.package = updated
                }
            }
        }
        .sheet(isPresented: $showQRCode) {
            NavigationStack {
                PackageQRCodeView(trackingId: package.trackingId)
            }
        }
    }
}

