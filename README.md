# ParkBotics

A prototype smart parking system. Ultrasonic sensors on a Raspberry Pi detect which spots are taken and update Firebase Firestore. An iOS app shows open spots on a color-coded map and predicts parking wait times based on given conditions.

*The iOS app was previously on the Apple App Store.*

## How it works
1. **Sensors (`SensorCode`):** a Raspberry Pi measures distance with ultrasonic sensors, decides whether each spot is occupied, and writes the result to Firestore.
2. **App (`SwiftUIApp`):** reads Firestore in real time and shows each spot on a color-coded map.
3. **Prediction:** I compared three machine learning models for parking wait times; a random forest did best (RMSE 0.73 hours).

## Tech
Raspberry Pi, Python, ultrasonic sensors, Firebase Firestore, Swift, SwiftUI, Core ML

## Run it
Secret keys are not included. Add your own Firebase service-account key to `SensorCode/` and your own `GoogleService-Info.plist` to `SwiftUIApp/`.

## Wait time prediction demo

https://github.com/user-attachments/assets/a274dcfd-35b4-40d9-aaf7-3585ea843c16

## Occupancy map demo

<img width="1280" height="720" alt="ParkBoticsDemo" src="https://github.com/user-attachments/assets/eb7f7386-bdd2-426d-b2ce-509079c6903a" />

## ParkBotics System Overview

<img width="512" height="174" alt="ParkBoticsSystemOverview" src="https://github.com/user-attachments/assets/82ee5964-39e6-44be-845b-c6c76c8f0687" />

## App Store

<img width="590" height="1278" alt="ParkBotics_AppStore" src="https://github.com/user-attachments/assets/852b40d4-0646-464a-9d16-23397a729d4f" />
