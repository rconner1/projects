//
//  WeeklyRowView.swift
//  project2
//
//  Created by Riley Conner on 9/29/25.
//

import SwiftUI
//makes 1 day in the weekly forecast
struct WeeklyRowView: View {
    let day: Day
    
    var body: some View {
        HStack {
            Text(day.weekday)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 60, alignment: .leading) //fixing the width so that all names take up the same space
            
            Spacer()
            
            if day.image == "sun.max.fill" {
                Image(systemName: day.image)
                    .font(.system(size: 25))
                    .foregroundColor(.yellow)
                    .frame(width: 30)
            } else {
                Image(systemName: day.image)
                    .font(.system(size: 25))
                    .foregroundColor(.white)
                    .frame(width: 30)
            }
            
            Spacer()
            
            HStack(spacing: 8) {
                Text(day.low + "°")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
                Rectangle()//makes a box shape
                    .fill(LinearGradient(colors: [.blue, .yellow, .red], startPoint: .leading, endPoint: .trailing))
                    //instead of doing the blue gradient like the example, I wanted to do blue to red (like cold to hot)
                    .frame(width: 80, height: 5) //makes the rectangle a thin bar
                    .cornerRadius(5) //barely round the corners
                
                Text(day.high + "°")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
            }
        }
        .padding(.vertical, 5)
    }
}

