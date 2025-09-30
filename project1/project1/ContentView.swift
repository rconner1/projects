//
//  ContentView.swift
//  project1
//
//  Created by Riley Conner on 9/19/25.
//

import SwiftUI

struct ContentView: View {
    @State private var progress: Double = 0.05 // this  makes the bar move
    var body: some View {
        ZStack{
            LinearGradient(
                    colors: [
                        Color(red: 0.70, green: 0.9, blue: 0.96), // light blue top
                        Color(red: 0.32, green: 0.6, blue: 0.73)  // darker blue bottom
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            VStack {
                HStack{
                    Image(systemName: "chevron.down")
                        .font(.title2)
                        .foregroundColor(.white)
                    Spacer()
                    Text("One for the road")
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "ellipsis")
                        .font(.title2)
                        .foregroundColor(.white)
                }
                Spacer()
                Image("project1image")
                    .resizable()
                    .aspectRatio(1, contentMode: .fill)
                    .frame(width: 350, height: 350)
                    .clipped()
                
                Spacer()
                HStack{
                    VStack(alignment: .leading,spacing:4){
                        Text("Breakeven")
                            .font(.system(size:25,weight:.bold,design:.rounded))
                            .foregroundColor(.white)
                        Text("The Script")
                            .font(.system(size:20,weight:.regular,design:.rounded))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    Image(systemName: "heart")
                        .font(.title2)
                        .foregroundColor(.white.opacity(0.7))
                }
                VStack(spacing: 2) {
                       Slider(value: $progress, in: 0...1)
                           .accentColor(.white)
                       HStack {
                           Text("0:11")
                               .font(.caption)
                               .foregroundColor(.white.opacity(0.7))
                           Spacer()
                           Text("-3:26")
                               .font(.caption)
                               .foregroundColor(.white.opacity(0.7))
                       }
                       .padding(.horizontal)
                   }
                
                HStack(spacing: 30) {
                        Image(systemName: "shuffle")
                        .foregroundColor(.green)
                        Image(systemName: "backward.end.fill")
                            .foregroundColor(.white)
                            .font(.title)
                        ZStack {
                            Circle()
                                .foregroundColor(.white)
                                .frame(width: 64, height: 64)
                            Image(systemName: "pause.fill")
                                .foregroundColor(Color(red: 0.32, green: 0.6, blue: 0.73))
                                .font(.system(size: 30))
                        }
                        Image(systemName: "forward.end.fill")
                            .foregroundColor(.white)
                            .font(.title)
                        Image(systemName: "speaker.wave.3.fill")
                            .foregroundColor(.green)
                    }
                    .padding(.vertical, 18)
                
                HStack(spacing: 24) {
                        Image(systemName: "hifispeaker")
                            .foregroundColor(.white)
                        Spacer()
                        Image(systemName: "square.and.arrow.up")
                            .foregroundColor(.white)
                        Image(systemName: "list.bullet")
                            .foregroundColor(.white)
                    }
                
                
                
            }
            .padding()
            
        }
    }
}

#Preview {
    ContentView()
}
