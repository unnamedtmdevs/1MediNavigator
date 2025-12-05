//
//  MedicationService.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class MedicationService {
    static let shared = MedicationService()
    
    private let userDefaultsKey = "medications_7268"
    
    private init() {}
    
    func saveMedications(_ medications: [Medication]) {
        if let encoded = try? JSONEncoder().encode(medications) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    func loadMedications() -> [Medication] {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey),
              let medications = try? JSONDecoder().decode([Medication].self, from: data) else {
            return []
        }
        return medications
    }
    
    func deleteMedication(_ medication: Medication, from medications: inout [Medication]) {
        medications.removeAll { $0.id == medication.id }
        saveMedications(medications)
    }
    
    func clearAllMedications() {
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
}

