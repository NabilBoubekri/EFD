//
//  CameraPreview.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 08/12/2025.
//

import SwiftUI
import AVFoundation

struct CameraPreview: UIViewRepresentable {
    class CameraController: NSObject {
        let session = AVCaptureSession()
        let previewLayer = AVCaptureVideoPreviewLayer()
        
        override init() {
            super.init()
            setupSession()
        }
        
        private func setupSession() {
            session.sessionPreset = .photo
            
            // Autorisation caméra
            AVCaptureDevice.requestAccess(for: .video) { granted in
                if granted { self.configureCamera() }
            }
        }
        
        private func configureCamera() {
            guard let device = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                       for: .video,
                                                       position: .back),
                  let input = try? AVCaptureDeviceInput(device: device)
            else { return }
            
            if session.canAddInput(input) {
                session.addInput(input)
            }
            
            previewLayer.videoGravity = .resizeAspectFill
            previewLayer.session = session
            
            DispatchQueue.global(qos: .userInitiated).async {
                self.session.startRunning()
            }
        }
    }
    
    let controller = CameraController()

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.layer.addSublayer(controller.previewLayer)
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        controller.previewLayer.frame = uiView.bounds  // 👈 IMPORTANT : ajuster à la taille
    }
}
