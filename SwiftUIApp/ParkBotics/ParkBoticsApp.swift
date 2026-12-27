//
//  ParkBoticsApp.swift
//  ParkBotics
//
//  Created by Dhanush Arun 
//

import SwiftUI
import Firebase

@main
struct ProjectNameApp: App {
    // Initialize Firebase
    init() {
        FirebaseApp.configure() 
    }
    
    var body: some Scene {
        WindowGroup {
            ParkingView()
        }
    }
}

