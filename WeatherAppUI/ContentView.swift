//
//  ContentView.swift
//  WeatherAppUI
//
//  Created by vinayagamoorthi on 22/05/26.
//

import SwiftUI

struct ContentView: View {
    
    let forecastDays: [(day: String, icon: String, color: Color, high: String, low: String)] = [
        ("Thu", "moon.fill", WeatherTheme.moonYellow, "33°", "29°"),
        ("Fri", "moon.fill", WeatherTheme.moonYellow, "32°", "28°"),
        ("Sat", "cloud.moon.fill", .white.opacity(0.9), "30°", "26°"),
        ("Sun", "cloud.fill", .white.opacity(0.85), "28°", "24°"),
        ("Mon", "cloud.rain.fill", .white.opacity(0.9), "26°", "22°"),
        ("Tue", "cloud.bolt.fill", .white.opacity(0.9), "25°", "21°")
    ]
    
    
    var body: some View {
        ZStack {
            WeatherTheme.backgroundGradient
                .ignoresSafeArea()
            VStack(spacing: 0) {
                topBar
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                
                headerSection
                    .padding(.top, 4)
                
                Spacer(minLength: 12)
                
                mainWeatherSection
                
                Spacer(minLength: 20)
                
                metricGold
                    .padding(.horizontal, 16)
                
                Spacer(minLength: 24)
                
                weeklyForecastSection
            }
        }
    }
    
    var topBar: some View {
        HStack {
            Button{} label: {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(.white)
            }
            Spacer()
        }
    }
    
    var headerSection: some View {
        VStack(spacing: 4) {
            Text("Wednesday, July 22")
                .font(.system(size: 15, weight: .light))
                .foregroundStyle(.white.opacity(0.95))
            Text("San Francisco, CA")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(.white)
        }
    }
    
    var mainWeatherSection: some View {
        VStack(spacing: 10) {
            Image(systemName: "cloud.moon.fill")
                .font(.system(size: 120, weight: .thin))
                .foregroundStyle(.white)
            Text("Partly Cloudy")
                .font(.system(size: 18, weight: .light))
                .foregroundStyle(.white.opacity(0.95))
            Text("27°")
                .font(.system(size: 88, weight: .thin))
                .foregroundStyle(.white)
            Text("Feels like 27°")
                .font(.system(size: 14, weight: .light))
                .foregroundStyle(.white.opacity(0.85))
            Text("H: 29°  L: 17°")
                .font(.system(size: 14, weight: .light))
                .foregroundStyle(.white.opacity(0.85))
        }
    }
    
    var metricGold: some View {
        HStack(spacing: 10) {
            WeatherMetricCard(icon: "drop.fill", iconColor: WeatherTheme.dropBlue, label: "Humidity", value: "62%")
            
            WeatherMetricCard(icon: "wind", iconColor: .white, label: "Wind", value: "12 km/h")
            
            WeatherMetricCard(icon: "gauge.with.dots.needle.67percent", iconColor: WeatherTheme.sunYellow, label: "Pressure", value: "1015 hPA")
            
            WeatherMetricCard(icon: "sunrise.fill", iconColor: WeatherTheme.sunYellow, label: "Sunrise", value: "5:56 AM")
        }
    }
    
    var weeklyForecastSection: some View {
        VStack(spacing: 14) {
            HStack(spacing: 0) {
                ForEach(forecastDays, id: \.day) {
                    item in
                    DailyForecastClumn(day: item.day, icon: item.icon, iconColor: item.color, high: item.high, low: item.low)
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, 18)
            .padding(.bottom, 18)
        }
        .background(
            RoundedRectangle(cornerRadius: 0)
                .fill(WeatherTheme.forecastPanel)
                .ignoresSafeArea(edges: .bottom)
        )
    }
}

#Preview {
    ContentView()
}
