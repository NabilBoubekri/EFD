//
//  EmptyMap.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//

import SwiftUI
import MapKit
import CoreLocation

struct EmptyMap: View {
    
    private let locationManager = CLLocationManager()
    @State var camera: MapCameraPosition = .automatic
    
    var body: some View {
            Map(position: $camera)
                .edgesIgnoringSafeArea(.all)
                .onAppear {
                    locationManager.requestWhenInUseAuthorization()
                    
                    if let location = locationManager.location {
                        camera = .region(MKCoordinateRegion(
                            center: location.coordinate,
                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                        ))
                    }
                }
        }
    }



#Preview {
    EmptyMap()
}
