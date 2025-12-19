//
//  EmptyMap.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//

import SwiftUI
import MapKit

struct EmptyMap: View {
    
    @State var camera: MapCameraPosition = .automatic
    
    var body: some View {
        Map(position: $camera)
            .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    EmptyMap()
}
