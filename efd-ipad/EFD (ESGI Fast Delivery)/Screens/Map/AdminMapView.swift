//
//  AdminMapView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

struct AdminMapView: View {

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Carte")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Visualisation des livreurs et colis")
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    AdminMapView()
        .preferredColorScheme(.dark)
}
