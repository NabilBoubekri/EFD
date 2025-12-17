//
//  PlanningView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

struct PlanningView: View {

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Planning")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Attribution des tournées")
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    PlanningView()
        .preferredColorScheme(.dark)
}
