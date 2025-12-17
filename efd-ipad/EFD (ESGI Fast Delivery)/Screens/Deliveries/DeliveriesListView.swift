//
//  DeliveriesListView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//

import SwiftUI

struct DeliveriesListView: View {

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Gestion des Packages")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("CRUD des colis")
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    DeliveriesListView()
        .preferredColorScheme(.dark)
}
