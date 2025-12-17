//
//  LivreursListView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

struct LivreursListView: View {

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Gestion des Livreurs")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Créer, modifier, bloquer un livreur")
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    LivreursListView()
        .preferredColorScheme(.dark)
}
