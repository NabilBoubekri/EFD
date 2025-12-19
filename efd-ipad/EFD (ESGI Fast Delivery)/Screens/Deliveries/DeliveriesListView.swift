//
//  DeliveriesListView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//

import SwiftUI

struct DeliveriesListView: View {
    
    @StateObject var viewModel: DeliveriesViewModel = .init()
    
    @Binding var selectedPackage: Package?
    
    let onCreate: () -> Void
    
    private let columns : [GridItem] = [
        GridItem(.adaptive(minimum: 320), spacing: 24)
    ]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if viewModel.isLoading{
                
                ProgressView("Chargement des packages...patience")
                    .foregroundColor(Color.gray) // couleur de la
            } else if let error = viewModel.errorMessage {
                
                Text(error)
                    .foregroundColor(.red)
            } else {
                ScrollView{
                    LazyVGrid(columns: columns, spacing: 24){
                        ForEach(viewModel.packages){ package in
                            
                            Button {
                                selectedPackage = package
                            } label: {
                                PackageCardView(package: package)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(32)
                }
            }
        }
        .navigationBarTitle("Packages")
        .task{
            await viewModel.loadPackages()
            
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    onCreate()
                } label: {
                    Image(systemName: "plus")
                }
            }
        }

    }
        
}



