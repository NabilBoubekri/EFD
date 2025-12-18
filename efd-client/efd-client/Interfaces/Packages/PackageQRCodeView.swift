//
//  PackageQRCodeView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 17/12/2025.
//

import SwiftUI

struct PackageQRCodeView: View {
    @Environment(\.dismiss) private var dismiss
    let trackingId: String
    
    var body: some View {
        VStack(spacing: 16) {
            Text("QR Code du colis")
                .font(.title2)
                .bold()
            
            if let uiImage = QRCodeGenerator.makeUIImage(from: trackingId, size: 260) {
                Image(uiImage: uiImage)
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 260, height: 260)
            } else {
                Text("Impossible de générer le QR code.")
                    .foregroundColor(.red)
            }
            
            Text("Tracking ID")
                .font(.headline)
            Text(trackingId)
                .font(.footnote)
                .foregroundColor(.secondary)
                .textSelection(.enabled)
            
            Spacer()
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Fermer") {
                            dismiss()
                        }
                    }
                }
        }
        .padding()
        .navigationTitle("QR Code")
    }
}
