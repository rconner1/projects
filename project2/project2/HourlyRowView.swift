//
//  HourlyRowView.swift
//  project2
//
//  Created by Riley Conner on 9/29/25.
//
import SwiftUI
//makes only 1 hour to include in the hourly forecast section
struct HourlyRowView: View {
    let hour: Hour

    var body: some View {
        VStack {
            Text(hour.time)
                .font(.system(size: 18))
                .foregroundColor(.white)
            if hour.image == "cloud.sun.fill"{
                Image(systemName: hour.image)
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.white, .yellow) //allows the clouds to be white
                    .font(.system(size: 30))
            } else{
                Image(systemName: hour.image)
                    .font(.system(size: 30))
                    
                    .foregroundColor(.yellow)
            }

            Text(hour.temp)
                .font(.system(size: 20))
                .foregroundColor(.white)
        }
        .frame(minWidth: 48)
    }
}
