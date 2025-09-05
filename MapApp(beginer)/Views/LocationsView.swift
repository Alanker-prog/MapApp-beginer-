//
//  LocationsView.swift
//  MapApp(beginer)
//
//  Created by Алан Парастаев on 01.09.2025.
//

import SwiftUI
import MapKit



struct LocationsView: View {
    
    @EnvironmentObject private var vm: LocationsViewModel
    
    
    var body: some View {
        ZStack {
            Map(coordinateRegion: $vm.mapRegion)
                        }
                        .ignoresSafeArea()
    }
}

#Preview {
    LocationsView()
        .environmentObject(LocationsViewModel())
}
