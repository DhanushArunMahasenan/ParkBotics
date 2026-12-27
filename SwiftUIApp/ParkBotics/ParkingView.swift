//
//  ContentView.swift
//  ParkBotics
//
//  Created by Dhanush Arun 
//

import SwiftUI
import Combine

struct ParkingView: View {
    // Variables
    @ObservedObject var viewModel = ViewModel() // Connect to the ViewModel
    @State private var Occupied = Color.red.opacity(0.8)
    @State private var notOccupied = Color.green.opacity(0.8)
    @State private var timerCancellable: AnyCancellable? // Store the timer subscription

    var body: some View {
        NavigationView {
            ZStack {
                // Background color
                Color.black
                    .ignoresSafeArea()

                VStack {
                    // Display ParkBotics with shadow
                    HStack {
                        Text("ParkBotics")
                            .fontWeight(.bold)
                            .font(.system(size: 40))
                            .foregroundColor(.white)
                            .shadow(color: Color.white, radius: 15, x: 5, y: 5)
                            .padding(.top, 10)
                    }

                    // Logo
                    Image("AppLogo")
                        .resizable()
                        .frame(width: 150.0, height: 150.0)
                        .padding(.top, 20)
                        .padding(.bottom, 20)

                    // Legend for spot occupancy
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(notOccupied)
                                .frame(width: 20, height: 20)
                            Text("Unoccupied spot")
                                .foregroundColor(.white)
                                .font(.system(size: 20))
                        }

                        HStack {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Occupied)
                                .frame(width: 20, height: 20)
                            Text("Occupied spot")
                                .foregroundColor(.white)
                                .font(.system(size: 20))
                        }
                    }
                    .padding(.bottom, 70)

                    // Status bar title
                    HStack {
                        Spacer()

                        RoundedRectangle(cornerRadius: 12)
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.blue, Color.purple]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: 200, height: 50)
                            .overlay(
                                Text("Status")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .font(.system(size: 20))
                            )

                        Spacer()
                    }
                    .padding(.bottom, 20)

                    // Dynamically update parking spots based on viewModel.parkingData
                    HStack(spacing: 20) {
                        ForEach(viewModel.parkingData.keys.sorted(), id: \.self) { key in
                            VStack(spacing: 5) {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(viewModel.parkingData[key]! ? Occupied : notOccupied)
                                    .frame(width: 60, height: 100)

                                Text("\(key)")
                                    .font(.caption)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .cornerRadius(10)
                    .padding(.bottom, 40)

                    // Prediction button brings user to the prediction page
                    NavigationLink(destination: PredictionView()) {
                        HStack {
                            Spacer()

                            RoundedRectangle(cornerRadius: 12)
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [Color.blue, Color.purple]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: 200, height: 50)
                                .overlay(
                                    HStack {
                                        Text("Prediction")
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .font(.system(size: 20))

                                        Image(systemName: "arrow.forward.square.fill")
                                            .foregroundColor(.white)
                                            .font(.system(size: 20))
                                    }
                                )

                            Spacer()
                        }
                    }
                    .padding(.bottom, 10)
                    .buttonStyle(PlainButtonStyle())

                }
            }
            .onAppear {
                // Fetch the parking status when the view appears
                viewModel.fetchLatestParkingStatus()

                // Set up a timer to fetch parking status every second
                timerCancellable = Timer.publish(every: 5.0, on: .main, in: .common)
                    .autoconnect()
                    .sink { _ in
                        viewModel.fetchLatestParkingStatus()
                    }
            }
            .onDisappear {
                // Cancel the timer when the view disappears
                timerCancellable?.cancel()
            }
        }
    }
}

#Preview {
    ParkingView()
}


