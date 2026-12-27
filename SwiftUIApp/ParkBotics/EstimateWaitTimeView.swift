//
//  EstimateWaitTimeView.swift
//  ParkBotics
//
//  Created by Dhanush Arun
//

import SwiftUI

struct EstimateWaitTimeView: View {
    @Binding var waitTime: Double
    @State private var goToHome: Bool = false // Add a flag for navigation

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack {
                
                Text("Estimated Wait Time")
                    .fontWeight(.bold)
                    .font(.system(size: 40))
                    .foregroundColor(.white)
                    .shadow(color: Color.white, radius: 15, x: 5, y: 5)
                
                Spacer()
                
                // Round the waitTime to 2 decimal places
                let roundedWaitTime = String(format: "%.2f", waitTime)
                
                Text("\(roundedWaitTime) hours")
                    .font(.system(size: 60))
                    .fontWeight(.bold)
                    .foregroundColor(.green)
                    .padding()
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(15)
                    .shadow(color: Color.white, radius: 10, x: 0, y: 5)
                
                Spacer()
                
                // Go to Home Button
                Button(action: {
                    goToHome = true // Set the flag to true to navigate
                }) {
                    Text("Go to Home")
                        .fontWeight(.bold)
                        .font(.system(size: 20))
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red.opacity(0.25))
                        .cornerRadius(10)
                        .shadow(color: Color.red.opacity(0.4), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal, 50)
                .padding(.bottom, 30)
                .buttonStyle(PlainButtonStyle())
            }
            .fullScreenCover(isPresented: $goToHome) {
                ParkingView() // Navigate to the ParkingView when the flag is true
            }
        }
    }
}

#Preview {
    EstimateWaitTimeView(waitTime: .constant(2.5))
}
