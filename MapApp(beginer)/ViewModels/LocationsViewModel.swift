//
//  LocationsViewModel.swift
//  MapApp(beginer)
//
//  Created by Алан Парастаев on 01.09.2025.
//


import MapKit
import SwiftUI


class LocationsViewModel: ObservableObject {
   // Тут ⬇️ массив с загруженными ⬇️ местоположениями
    @Published var locations: [Location]
    // Текущее место положение на карье
    @Published var mapLocation: Location {
        didSet {
            updateMapRegion(location: mapLocation)
        }
    }
    //(мыштаб карты)
    @Published var mapRegion: MKCoordinateRegion = MKCoordinateRegion()
    let mapSpan = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    
    //Такой инит защитит от краша, если массив будет пустым.
    init() {
        let locations = LocationsDataService.locations
        self.locations = locations
        
        guard let first = locations.first else {
            fatalError("LocationsDataService returned empty locations array")
        }
        
        self.mapLocation = first
        self.updateMapRegion(location: first)
    }
    
    private func updateMapRegion(location: Location) {
            withAnimation(.easeInOut) {
                mapRegion = MKCoordinateRegion(
                    center: location.coordinates,
                    span: mapSpan
                )
            }
        }
        
    }

