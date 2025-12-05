//
//  Medication.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

struct Medication: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var dosage: String
    var frequency: String
    var time: Date
    var isActive: Bool
    var notes: String
    
    init(id: UUID = UUID(), name: String, dosage: String, frequency: String, time: Date, isActive: Bool = true, notes: String = "") {
        self.id = id
        self.name = name
        self.dosage = dosage
        self.frequency = frequency
        self.time = time
        self.isActive = isActive
        self.notes = notes
    }
}

