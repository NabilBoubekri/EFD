//
//  QRCodeGenerator.swift
//  efd-client
//
//  Created by Nabil Boubekri on 17/12/2025.
//

import UIKit
import CoreImage.CIFilterBuiltins

enum QRCodeGenerator {
    static func makeUIImage(from text: String, size: CGFloat = 256) -> UIImage? {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.setValue(Data(text.utf8), forKey: "inputMessage")
        filter.correctionLevel = "M"

        guard let outputImage = filter.outputImage else { return nil }

        let scaleX = size / outputImage.extent.size.width
        let scaleY = size / outputImage.extent.size.height
        let scaledImage = outputImage.transformed(by: CGAffineTransform(scaleX: scaleX, y: scaleY))

        guard let cgImage = context.createCGImage(scaledImage, from: scaledImage.extent) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}
