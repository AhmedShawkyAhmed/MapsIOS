//
//  GoogleMapView.swift
//  MapsIOS
//
//  Created by Ahmed Shawky on 09/10/2025.
//

import SwiftUI
import GoogleMaps

struct GoogleMapMarkers: UIViewRepresentable {
    
    let spaces: [SpaceModel]
    private let markerColors: [UIColor] = [.systemRed, .systemBlue, .systemGreen, .systemOrange, .systemPink, .systemTeal, .systemIndigo, .systemYellow, .systemMint, .systemCyan]
    
    private let initialCameraPosition = GMSCameraPosition(
        latitude: 30.0444,
        longitude: 31.2357,
        zoom: 11.0
    )

    func makeUIView(context: Context) -> GMSMapView {
        
        let options = GMSMapViewOptions()
        options.camera = initialCameraPosition
        
        let mapView = GMSMapView(options: options)
        
        mapView.settings.scrollGestures = true
        mapView.settings.zoomGestures = true
        mapView.settings.rotateGestures = true
        mapView.settings.tiltGestures = true
        mapView.isUserInteractionEnabled = true
        mapView.mapType = .normal
        
        // Note: setting minZoom and maxZoom to the same value (1.0) will prevent zooming completely.
        // It's usually best to remove this line or set a proper range (e.g., 1.0 to 20.0).
        // mapView.setMinZoom(1.0, maxZoom: 1.0)
        
        for (index, space) in spaces.enumerated() {
            let marker = GMSMarker()
            marker.position = CLLocationCoordinate2D(latitude: space.lat, longitude: space.lng)
            
            marker.title = "Route Point"
            marker.icon = GMSMarker.markerImage(with: markerColors[index % markerColors.count])
            
            marker.map = mapView
        }
        
        let path = GMSMutablePath()
        for space in spaces {
            path.add(CLLocationCoordinate2D(latitude: space.lat, longitude: space.lng))
        }
        
        let route = GMSPolyline(path: path)
        route.strokeWidth = 5
        route.strokeColor = .systemBlue
        route.map = mapView
        
        var bounds = GMSCoordinateBounds()
        for space in spaces {
            bounds = bounds.includingCoordinate(CLLocationCoordinate2D(latitude: space.lat, longitude: space.lng))
        }
        mapView.moveCamera(GMSCameraUpdate.fit(bounds, withPadding: 32))
        
        return mapView
    }

    func updateUIView(_ uiView: GMSMapView, context: Context) {
        // Only updates that react to SwiftUI state changes should go here.
        // Since you're not using @State or @Binding, this can remain empty.
    }
}
