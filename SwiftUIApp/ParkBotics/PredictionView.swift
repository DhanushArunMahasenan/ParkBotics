//
//  PredictionView.swift
//  ParkBotics
//
//  Created by Dhanush Arun 
//

import SwiftUI

struct PredictionView: View {
    @State private var temperature: String = ""
    @State private var isRaining: String = "No"
    @State private var trafficLevel: String = "Low"
    @State private var vehicleType: String = "Car"
    @State private var noiseLevel: String = ""
    @State private var distanceFromExit: String = ""
    @State private var navigateToEstimate: Bool = false
    @State private var waitTime: Double = 0.61

    let rainOptions = ["Yes", "No"]
    let trafficOptions = ["Low", "Medium", "High"]
    let vehicleOptions = ["Car", "Electric Vehicle", "Motorcycle"]

    let parkingPredictor = try? ParkingAvailabilityPredictor(configuration: .init())

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 30) {
                        // Title included in the ScrollView
                        Text("Wait2Park")
                            .fontWeight(.bold)
                            .font(.system(size: 50))
                            .foregroundStyle(
                                LinearGradient(gradient: Gradient(colors: [Color.purple, Color.blue]),
                                               startPoint: .topLeading, endPoint: .bottomTrailing)
                            )
                            .shadow(color: Color.white.opacity(0.7), radius: 20, x: 5, y: 5)
                            .padding(.top, 37)
                            .padding(.bottom, 20)

                        styledFeatureBlock(
                            title: "Temperature (°F)",
                            color: .yellow,
                            content: TextField("Enter value", text: $temperature)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .frame(width: 150)
                        )

                        styledFeatureBlock(
                            title: "Raining",
                            color: .cyan,
                            content: Picker(selection: $isRaining, label: Text("")) {
                                ForEach(rainOptions, id: \.self) { option in
                                    Text(option)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .frame(width: 150)
                        )

                        styledFeatureBlock(
                            title: "Traffic Level",
                            color: .green,
                            content: Picker(selection: $trafficLevel, label: Text("")) {
                                ForEach(trafficOptions, id: \.self) { option in
                                    Text(option)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .frame(width: 150)
                        )

                        styledFeatureBlock(
                            title: "Vehicle",
                            color: .orange,
                            content: Picker(selection: $vehicleType, label: Text("")) {
                                ForEach(vehicleOptions, id: \.self) { option in
                                    Text(option)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .frame(width: 150)
                        )

                        styledFeatureBlock(
                            title: "Noise Level (dB)",
                            color: .red,
                            content: HStack {
                                TextField("Enter value", text: $noiseLevel)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .frame(width: 150)
                                Text("dB")
                                    .foregroundColor(.white)
                                    .fontWeight(.bold)
                                    .padding(.trailing, 10)
                            }
                        )

                        styledFeatureBlock(
                            title: "Distance to Exit (m)",
                            color: .purple,
                            content: TextField("Enter value", text: $distanceFromExit)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .frame(width: 150)
                        )

                        Button(action: {
                            if let temperature = Double(temperature), let distance = Double(distanceFromExit) {
                                let weatherPrecipitation: Int64 = isRaining == "Yes" ? 1 : 0
                                let noiseLevelValue: Double = Double(noiseLevel) ?? 0.0

                                do {
                                    let prediction = try parkingPredictor?.prediction(
                                        Weather_Temperature: temperature,
                                        Weather_Precipitation: weatherPrecipitation,
                                        Nearby_Traffic_Level: trafficLevel,
                                        Vehicle_Type: vehicleType,
                                        Environmental_Noise_Level: noiseLevelValue,
                                        Proximity_To_Exit: distance
                                    )

                                    if let predictedWaitTime = prediction?.Parking_Duration {
                                        waitTime = predictedWaitTime
                                    }
                                } catch {
                                    print("Error during prediction: \(error)")
                                }
                            }
                            navigateToEstimate = true
                        }) {
                            Text("Submit")
                                .fontWeight(.bold)
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(isButtonDisabled ? Color.gray : Color.red.opacity(0.25))
                                .cornerRadius(10)
                                .shadow(color: Color.red.opacity(isButtonDisabled ? 0 : 0.4), radius: 10, x: 0, y: 5)
                        }
                        .padding(.horizontal, 50)
                        .padding(.bottom, 20)
                        .disabled(isButtonDisabled)
                        .buttonStyle(PlainButtonStyle())
                        .fullScreenCover(isPresented: $navigateToEstimate) {
                            EstimateWaitTimeView(waitTime: $waitTime)
                                .navigationBarBackButtonHidden(true)
                        }
                    }
                    .padding(.bottom, 30)
                }
            }
        }
    }

    func styledFeatureBlock<Content: View>(title: String, color: Color, content: Content) -> some View {
        HStack {
            Spacer()
            RoundedRectangle(cornerRadius: 12)
                .fill(color.opacity(0.3))
                .frame(height: 62)
                .overlay(
                    HStack(spacing: 20) {
                        Text(title)
                            .fontWeight(.bold)
                            .foregroundColor(color)
                            .font(.system(size: 18))
                            .padding(.leading, 10)
                        content
                    }
                    .padding(.horizontal)
                )
            Spacer()
        }
        .padding(.horizontal, 10)
    }

    private var isButtonDisabled: Bool {
        temperature.isEmpty || noiseLevel.isEmpty || distanceFromExit.isEmpty || Double(temperature) == nil || Double(noiseLevel) == nil || Double(distanceFromExit) == nil
    }
}

#Preview {
    PredictionView()
}
