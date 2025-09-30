//
//  CurrentWeatherView.swift
//  project2
//
//  Created by Riley Conner on 9/29/25.
//

import SwiftUI
 //View for the top of the screen (Chapel Hill, temperature, sunny weather, and hig and low temp)
struct CurrentWeatherView: View {
    let location: String
    let temp: String
    let weather: String
    let high: String
    let low: String
    
    var body: some View {
        VStack(spacing: 8) {
            Text(location)
                .font(.system(size: 35, weight: .light))
                .foregroundColor(.white)
            //makes the big chapel hill text
            
            HStack(alignment: .top, spacing: 0) {
                Text(temp)
                    .font(.system(size: 100,  weight: .thin))
                    .foregroundColor(.white)
                Text("°")
                    .font(.system(size: 60, weight: .thin))
                    .foregroundColor(.white)
                    .padding(.top, 10)
                //makes the big 55 degrees sign
            }
            
            .padding(.bottom, -10) //makes sunny closer to 55
            Text(weather)
                .font(.system(size: 24, weight: .light))
                .foregroundColor(.white)
            // this makes the type of weather (sunny)
            
            
            Text("H:\(high)°  L:\(low)°")
                .font(.system(size: 20))
                .foregroundColor(.white)
        }
    }
}
// weight: .thin is thinnest weight, weight: .light is slightly thicker

