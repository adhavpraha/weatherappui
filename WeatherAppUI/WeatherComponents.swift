//
//  WeatherComponents.swift
//  WeatherAppUI
//
//  Created by vinayagamoorthi on 22/05/26.
//

import SwiftUI

struct WeatherMetricCard: View {
    let icon: String
    let iconColor: Color
    let label: String
    let value: String
    
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundStyle(iconColor)
                .frame(height: 26)
            Text(label)
                .font(.system(size: 11, weight: .regular))
                .foregroundStyle(.white.opacity(0.85))
            Text(value)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .padding(.horizontal, 6)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(WeatherTheme.cardBackground)
        )
    }
}

struct DailyForecastClumn: View {
    let day: String
    let icon: String
    let iconColor: Color
    let high: String
    let low: String
    
    var body: some View {
        VStack(spacing: 8) {
            Text(day)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.white)
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundStyle(iconColor)
                .frame(height: 28)
            
            Text(high)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.white)
            
            Text(low)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(.white.opacity(0.55))
        }
        .frame(maxWidth: .infinity)
    }
}
