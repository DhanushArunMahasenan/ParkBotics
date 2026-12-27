//
//  ViewModel.swift
//  ParkBotics
//
//  Created by Dhanush Arun 
//


import SwiftUI
import Firebase

class ViewModel: ObservableObject {
    @Published var parkingData: [String: Bool] = [:]
    
    func fetchLatestParkingStatus() {
        let db = Firestore.firestore()
        let collections = ["P1", "P2"]
        
        for collectionName in collections {
            db.collection(collectionName)
                .getDocuments { snapshot, error in
                    if let error = error {
                        print("Error fetching data from \(collectionName): \(error.localizedDescription)")
                    } else {
                        print("Data fetched successfully from \(collectionName)")
                        
                        // Assuming 'occupancy' field is in the document
                        if let snapshot = snapshot, let document = snapshot.documents.first {
                            let data = document.data()
                            if let occupancy = data["occupancy"] as? Bool {
                                DispatchQueue.main.async {
                                    self.parkingData[collectionName] = occupancy
                                }
                            }
                        }
                    }
            }
        }
    }
}



