//
//  QRScanView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 15/12/2025.
//

import SwiftUI
import Foundation

struct QRScanView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        QRScannerView { scannedValue in
            handleQRCode(scannedValue)
        }
        .ignoresSafeArea()
    }

    private func handleQRCode(_ value: String) {
        guard
            let data = value.data(using: .utf8),
            let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
            let trackingId = json["trackingId"] as? String
        else {
            dismiss()
            return
        }

        PackagesAPI.deliver(trackingId: trackingId) {
            dismiss()
        }
    }
}
