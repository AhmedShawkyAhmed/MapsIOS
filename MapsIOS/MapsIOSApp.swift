//
//  MapsIOSApp.swift
//  MapsIOS
//
//  Created by Ahmed Shawky on 09/10/2025.
//

import SwiftUI

@main
struct MapsIOSApp: App {
    
    @UIApplicationDelegateAdaptor(GoogleMapDelegateAdapter.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            RootSwitcherView()
        }
    }
}

private enum MapScreen: String, CaseIterable, Identifiable {
    case appleMarkers = "Apple Markers"
    case appleHeat = "Apple Heat"
    case googleMarkers = "Google Markers"
    case googleHeat = "Google Heat"
    case interactive = "Interactive"
    
    var id: String { rawValue }
}

private struct RootSwitcherView: View {
    @State private var selected: MapScreen = .appleMarkers
    
    var body: some View {
        ZStack(alignment: .top) {
            currentView
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(MapScreen.allCases) { screen in
                        Button(screen.rawValue) {
                            selected = screen
                        }
                        .font(.system(size: 13, weight: .semibold))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(selected == screen ? Color.blue : Color.white.opacity(0.92))
                        .foregroundStyle(selected == screen ? Color.white : Color.black)
                        .clipShape(Capsule())
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
            }
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding(.top, 8)
            .padding(.horizontal, 12)
        }
    }
    
    @ViewBuilder
    private var currentView: some View {
        switch selected {
        case .appleMarkers:
            AppleMapMarkersContentView()
        case .appleHeat:
            AppleHeatMapContentView()
        case .googleMarkers:
            GoogleMapMarkerContentView()
        case .googleHeat:
            GoogleHeatMapContentView()
        case .interactive:
            InteractiveMapContentView()
        }
    }
}
