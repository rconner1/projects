//
//  ContentView.swift
//  project2
//
//  Created by Riley Conner on 9/26/25.
//

import SwiftUI

struct ContentView: View {
    let hours = [
        Hour(time: "Now", image: "sun.max.fill", temp: "54°"),
        Hour(time: "1PM", image: "sun.max.fill", temp: "55°"),
        Hour(time: "2PM", image: "sun.max.fill", temp: "57°"),
        Hour(time: "3PM", image: "cloud.sun.fill", temp: "53°"),
        Hour(time: "4PM", image: "sun.max.fill", temp: "51°"),
        Hour(time: "5PM", image: "cloud.sun.fill", temp: "50°")
    ]
    
    let weeks = [
        Day(weekday: "Today", image: "cloud.fill", high: "57", low: "45"),
        Day(weekday: "Mon", image: "sun.max.fill", high: "70", low: "54"),
        Day(weekday: "Tue", image: "cloud.fill", high: "52", low: "43"),
        Day(weekday: "Wed", image: "cloud.fill", high: "45", low: "33"),
        Day(weekday: "Thu", image: "sun.max.fill", high: "32", low: "28"),
        Day(weekday: "Fri", image: "cloud.fill", high: "33", low: "25"),
        Day(weekday: "Sat", image: "snow", high: "30", low: "23")
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.1, green: 0.6, blue: 0.99),
                    Color(red: 0.7, green: 0.9, blue: 0.98)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            //above makes the top darker blue and the bottom lighter blue
            .ignoresSafeArea() //to get the whole screen
            
            VStack(spacing: 0) {
                StatusBarView(time: "10:58")
                Spacer()
                Spacer()
                Spacer()
                Spacer() //lots of spacers to push the top row way up
                CurrentWeatherView(
                    location: "Chapel Hill",
                    temp: "55",
                    weather: "Sunny",
                    high: "57",
                    low: "45"
                )
                
                Spacer()
                VStack(spacing: 16) {
                    HourlyForecastView(hours: hours)
                        .padding(.horizontal, 15)
                    
                    WeeklyForecastView(days: weeks)
                        .padding(.horizontal, 15)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

#Preview {
    ContentView()
}

