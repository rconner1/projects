//
//  WeeklyForecastView.swift
//  project2
//
//  Created by Riley Conner on 9/29/25.
//

import SwiftUI
//makes the entire weekly forecast section
struct WeeklyForecastView: View {
    let days: [Day] //array of day objects
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "calendar")
                    .font(.system(size: 15))
                    .foregroundColor(.white.opacity(0.8))
                Text("10-DAY FORECAST")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white.opacity(0.8))
            }
            
            VStack(spacing: 10) {
                ForEach(days) { day in
                    WeeklyRowView(day: day) //makes a weeklyrowview for each day
                    
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .background(
            RoundedRectangle(cornerRadius: 15) //makes the rectangle border around weekly forcast
                .fill(Color.black.opacity(0.05))
        )
    }
}

