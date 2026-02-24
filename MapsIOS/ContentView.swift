//
//  ContentView.swift
//  MapsIOS
//
//  Created by Ahmed Shawky on 09/10/2025.
//

import MapKit
import SwiftUI

// Apple Map with markers
struct AppleMapMarkersContentView: View {
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 30.0444, longitude: 31.2357), // Cairo
            span: MKCoordinateSpan(latitudeDelta: 0.22, longitudeDelta: 0.22)
        )
    )
    
    private let routePoints = generateCairoRoutePoints()
    private let markerColors: [Color] = [.red, .blue, .green, .orange, .pink, .teal, .indigo, .yellow, .mint, .cyan]
    private var routeCoordinates: [CLLocationCoordinate2D] {
        routePoints.map { CLLocationCoordinate2D(latitude: $0.lat, longitude: $0.lng) }
    }

    var body: some View {
        Map(position: $cameraPosition) {
            MapPolyline(coordinates: routeCoordinates)
                .stroke(.blue, lineWidth: 5)
            
            ForEach(Array(routePoints.enumerated()), id: \.element.id) { index, point in
                let markerColor = markerColors[index % markerColors.count]
                Annotation("Route Point", coordinate: CLLocationCoordinate2D(latitude: point.lat, longitude: point.lng)) {
                    Circle()
                        .fill(markerColor)
                        .frame(width: 11, height: 11)
                        .overlay {
                            Circle()
                                .stroke(.white, lineWidth: 2)
                        }
                }
            }
        }
        .ignoresSafeArea()
    }
}

// Apple Map with HeatMap
struct AppleHeatMapContentView: View {
    let spaces = generateNearbySpaces(count: 100)

    var body: some View {
        AppleHeatMap(points: spaces)
            .ignoresSafeArea()
    }
}

// Google Maps with markers
struct GoogleMapMarkerContentView: View {
    private let routePoints = generateCairoRoutePoints()
        
    var body: some View {
        GoogleMapMarkers(spaces: routePoints)
            .edgesIgnoringSafeArea(.all)
    }
}

// Google Maps with HeatMap
struct GoogleHeatMapContentView: View {
    let spaces = generateNearbySpaces(count: 150)
    
    var body: some View {
        GoogleHeatMap(spaces: spaces)
            .ignoresSafeArea()
    }
}


// Interactive SVG Map
struct InteractiveMapContentView: View {
    var body: some View {
        InteractiveWorldMap()
    }
}

private func generateCairoRoutePoints() -> [SpaceModel] {
    // Route anchors around central Cairo and Giza.
    let anchors: [CLLocationCoordinate2D] = [
        .init(latitude: 29.9765, longitude: 31.1313), // Giza Pyramids
        .init(latitude: 30.0131, longitude: 31.2089), // Cairo Tower
        .init(latitude: 30.0444, longitude: 31.2357), // Downtown Cairo
        .init(latitude: 30.0478, longitude: 31.2626), // Al Azhar Park area
        .init(latitude: 30.0733, longitude: 31.2856), // Abbassia area
        .init(latitude: 30.1120, longitude: 31.4000)  // Heliopolis side
    ]
    
    let pointsPerSegment = 4
    var route: [SpaceModel] = []
    
    for index in 0..<(anchors.count - 1) {
        let start = anchors[index]
        let end = anchors[index + 1]
        
        for step in 0..<pointsPerSegment {
            let t = Double(step) / Double(pointsPerSegment)
            let lat = start.latitude + ((end.latitude - start.latitude) * t)
            let lng = start.longitude + ((end.longitude - start.longitude) * t)
            route.append(SpaceModel(lat: lat, lng: lng))
        }
    }
    
    if let last = anchors.last {
        route.append(SpaceModel(lat: last.latitude, lng: last.longitude))
    }
    
    return route
}
