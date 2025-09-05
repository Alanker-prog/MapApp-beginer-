//
//  Location.swift
//  MapApp(beginer)
//
//  Created by Алан Парастаев on 01.09.2025.
//

import Foundation
import MapKit


struct Location: Identifiable {

    let name: String
    let cityName: String
    let coordinates: CLLocationCoordinate2D
    let description: String
    let imageNames: [String]
    let link: String
    
    var id: String {
        name + cityName
    }
}
