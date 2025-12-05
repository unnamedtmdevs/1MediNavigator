//
//  Symptom.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

struct Symptom: Identifiable, Codable {
    let id: UUID
    let name: String
    let category: String
    var isSelected: Bool
    
    init(id: UUID = UUID(), name: String, category: String, isSelected: Bool = false) {
        self.id = id
        self.name = name
        self.category = category
        self.isSelected = isSelected
    }
}

struct SymptomAnalysis: Identifiable {
    let id = UUID()
    let possibleConditions: [MedicalCondition]
    let selfCareTips: [String]
    let severity: SeverityLevel
    
    enum SeverityLevel: String {
        case mild = "Mild"
        case moderate = "Moderate"
        case severe = "Severe"
        case emergency = "Emergency"
    }
}

struct MedicalCondition: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let commonSymptoms: [String]
    let selfCareTips: [String]
}

