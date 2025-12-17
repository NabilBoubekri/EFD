//
//  TourneeListView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

struct TourneeListView: View {

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Tournées")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Gestion des tournées")
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    TourneeListView()
        .preferredColorScheme(.dark)
}
