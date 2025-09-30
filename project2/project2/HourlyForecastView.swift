//
//  HourlyForecastView.swift
//  project2
//
//  Created by Riley Conner on 9/29/25.
//

import SwiftUI
//makes the entire hourly forecast section
struct HourlyForecastView: View {
    let hours: [Hour] // makes an array of hour objects to keep all the hourly forecasts
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "clock")
                    .font(.system(size: 15))
                    .foregroundColor(.white.opacity(0.8))
                Text("HOURLY FORECAST")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white.opacity(0.8))
            }
            
            ScrollView(.horizontal, showsIndicators: false) { //show indicators = false hides the bar for scrolling
                HStack(spacing: 20) {
                    ForEach(hours) { hour in
                        HourlyRowView(hour: hour)
                    }
                }
                .padding(.horizontal, 5)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .background(
            RoundedRectangle(cornerRadius: 15) //makes the rectangle border around hourly forcast
                .fill(Color.black.opacity(0.05))
        )
    }
}


