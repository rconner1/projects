//
//  StatusBarView.swift
//  project2
//
//  Created by Riley Conner on 9/29/25.
//

import SwiftUI
//makes the very top HStack with the time, and wifi and battery
struct StatusBarView: View {
    let time: String
    
    var body: some View {
        HStack {
            Text(time)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.black)
                .padding(.horizontal, 20)
            Spacer()
            
            HStack(spacing: 8) {
                Image(systemName: "ellipsis")
                    .font(.system(size: 20))
                    .foregroundColor(.gray)
                Image(systemName: "wifi")
                    .font(.system(size: 20))
                    .foregroundColor(.black)
                Image(systemName: "battery.100")
                    .font(.system(size: 20))
                    .foregroundColor(.black)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
    }
}

