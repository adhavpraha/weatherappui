//
//  WeatherTheme.swift
//  WeatherAppUI
//
//  Created by vinayagamoorthi on 22/05/26.
//

import SwiftUI

enum WeatherTheme {
    static let bgTop = Color(red: 8/255, green: 20/255, blue: 48/255)
    static let bgMid = Color(red: 14/255, green: 42/255, blue: 78/255)
    static let bgBottom = Color(red: 22/255, green: 62/255, blue: 98/255)
    static let cardBackground = Color.white.opacity(0.12)
    static let forecastPanel = Color(red: 12/255, green: 38/255, blue: 72/255).opacity(0.92)
    
    static let dropBlue = Color(red: 0.45, green: 0.75, blue:  1.0)
    static let gaugeAccent = Color(red: 0.55, green: 0.85, blue:  0.95)
    static let sunYellow = Color(red: 1.0, green: 0.85, blue:  0.35)
    static let moonYellow = Color(red: 1.0, green: 0.82, blue:  0.4)
    
    static var backgroundGradient: LinearGradient {
        LinearGradient(stops: [
            .init(color: bgTop, location: 0),
            .init(color: bgMid, location: 0.45),
            .init(color: bgBottom, location: 1)
        ], startPoint: .top, endPoint: .bottom)
    }
}
