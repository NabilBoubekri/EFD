//
//  QRScannerView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 15/12/2025.
//


import SwiftUI
import AVFoundation

struct QRScannerView: UIViewControllerRepresentable {

    var onCodeScanned: (String) -> Void

    func makeUIViewController(context: Context) -> ScannerViewController {
        let vc = ScannerViewController()
        vc.onCodeScanned = onCodeScanned
        return vc
    }

    func updateUIViewController(_ uiViewController: ScannerViewController, context: Context) {}
}
