//
//  DeliveryMapView.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 27/10/2025.
//

import SwiftUI
import MapKit


@available(iOS 17.0, *)
struct DeliveryMapView: View {
    
    let EsgiLocation: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 48.849321920667634, longitude: 2.3897342999999998)
    
    let NationLocation: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 48.84865827444646, longitude: 2.3959355672727773)
    
    @State var camera: MapCameraPosition = .automatic
    
    var body: some View {
        if #available(iOS 17.0, *) {
            Map(position: $camera){
                Marker("ESGI", systemImage: "building.columns",coordinate: EsgiLocation)
                   
            }
            .safeAreaInset(edge: .bottom){
                HStack{
                    Spacer()
                    Button{
                        // center on Nation
                        camera = .region(MKCoordinateRegion(center: NationLocation, latitudinalMeters: 200,
                            longitudinalMeters: 200))
                        }label: {
                            Text("Go to Nation")
                    }
                    Spacer()
                }
                .padding(.top)
                .background(.thinMaterial)
            }
        } else {
            
        }
    }
}

#Preview {
    if #available(iOS 17.0, *) {
        DeliveryMapView()
    } else {
        // Fallback on earlier versions
    }
}
