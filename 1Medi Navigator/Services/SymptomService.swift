//
//  SymptomService.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class SymptomService {
    static let shared = SymptomService()
    
    private init() {}
    
    func getAvailableSymptoms() -> [Symptom] {
        return [
            Symptom(name: "Fever", category: "General"),
            Symptom(name: "Headache", category: "Neurological"),
            Symptom(name: "Cough", category: "Respiratory"),
            Symptom(name: "Sore Throat", category: "Respiratory"),
            Symptom(name: "Fatigue", category: "General"),
            Symptom(name: "Nausea", category: "Digestive"),
            Symptom(name: "Dizziness", category: "Neurological"),
            Symptom(name: "Chest Pain", category: "Cardiac"),
            Symptom(name: "Shortness of Breath", category: "Respiratory"),
            Symptom(name: "Abdominal Pain", category: "Digestive"),
            Symptom(name: "Runny Nose", category: "Respiratory"),
            Symptom(name: "Muscle Aches", category: "Musculoskeletal"),
            Symptom(name: "Joint Pain", category: "Musculoskeletal"),
            Symptom(name: "Skin Rash", category: "Dermatological"),
            Symptom(name: "Vomiting", category: "Digestive")
        ]
    }
    
    func analyzeSymptoms(_ symptoms: [Symptom]) -> SymptomAnalysis {
        let selectedSymptoms = symptoms.filter { $0.isSelected }
        
        // Emergency symptoms
        let emergencySymptoms = ["Chest Pain", "Shortness of Breath"]
        let hasEmergencySymptom = selectedSymptoms.contains { emergencySymptoms.contains($0.name) }
        
        if hasEmergencySymptom {
            return SymptomAnalysis(
                possibleConditions: [
                    MedicalCondition(
                        name: "Potential Emergency",
                        description: "Your symptoms may indicate a serious condition requiring immediate medical attention.",
                        commonSymptoms: emergencySymptoms,
                        selfCareTips: ["Call emergency services immediately", "Do not drive yourself", "Stay calm and remain seated"]
                    )
                ],
                selfCareTips: ["Seek immediate medical attention", "Call emergency services (911)", "Do not delay treatment"],
                severity: .emergency
            )
        }
        
        // Analyze based on symptom combinations
        let conditions = getPossibleConditions(for: selectedSymptoms)
        let severity = determineSeverity(for: selectedSymptoms)
        let tips = getSelfCareTips(for: selectedSymptoms, severity: severity)
        
        return SymptomAnalysis(
            possibleConditions: conditions,
            selfCareTips: tips,
            severity: severity
        )
    }
    
    private func getPossibleConditions(for symptoms: [Symptom]) -> [MedicalCondition] {
        var conditions: [MedicalCondition] = []
        
        let symptomNames = symptoms.map { $0.name }
        
        // Common Cold
        if symptomNames.contains("Runny Nose") || symptomNames.contains("Sore Throat") || symptomNames.contains("Cough") {
            conditions.append(MedicalCondition(
                name: "Common Cold",
                description: "A viral infection of the upper respiratory tract that is usually harmless and resolves on its own.",
                commonSymptoms: ["Runny Nose", "Sore Throat", "Cough", "Mild Fever"],
                selfCareTips: ["Rest and stay hydrated", "Use over-the-counter cold medications", "Gargle with warm salt water", "Use a humidifier"]
            ))
        }
        
        // Flu
        if symptomNames.contains("Fever") && (symptomNames.contains("Muscle Aches") || symptomNames.contains("Fatigue")) {
            conditions.append(MedicalCondition(
                name: "Influenza (Flu)",
                description: "A viral infection that attacks the respiratory system, typically more severe than a common cold.",
                commonSymptoms: ["Fever", "Muscle Aches", "Fatigue", "Cough", "Headache"],
                selfCareTips: ["Get plenty of rest", "Stay hydrated with fluids", "Consider antiviral medications", "Isolate to prevent spread"]
            ))
        }
        
        // Migraine
        if symptomNames.contains("Headache") && (symptomNames.contains("Nausea") || symptomNames.contains("Dizziness")) {
            conditions.append(MedicalCondition(
                name: "Migraine",
                description: "A neurological condition characterized by intense, debilitating headaches.",
                commonSymptoms: ["Severe Headache", "Nausea", "Sensitivity to Light", "Dizziness"],
                selfCareTips: ["Rest in a dark, quiet room", "Apply cold compress", "Stay hydrated", "Avoid triggers like bright lights"]
            ))
        }
        
        // Gastroenteritis
        if symptomNames.contains("Nausea") && (symptomNames.contains("Vomiting") || symptomNames.contains("Abdominal Pain")) {
            conditions.append(MedicalCondition(
                name: "Gastroenteritis",
                description: "Inflammation of the digestive tract, commonly called stomach flu.",
                commonSymptoms: ["Nausea", "Vomiting", "Abdominal Pain", "Diarrhea"],
                selfCareTips: ["Stay hydrated with clear fluids", "Eat bland foods (BRAT diet)", "Rest your stomach", "Avoid dairy and caffeine"]
            ))
        }
        
        if conditions.isEmpty {
            conditions.append(MedicalCondition(
                name: "General Malaise",
                description: "Your symptoms may indicate general discomfort or minor illness. Monitor your condition.",
                commonSymptoms: symptomNames,
                selfCareTips: ["Rest and monitor symptoms", "Stay hydrated", "Consider over-the-counter relief", "Consult a doctor if symptoms persist"]
            ))
        }
        
        return conditions
    }
    
    private func determineSeverity(for symptoms: [Symptom]) -> SymptomAnalysis.SeverityLevel {
        let count = symptoms.count
        let symptomNames = symptoms.map { $0.name }
        
        if symptomNames.contains("Chest Pain") || symptomNames.contains("Shortness of Breath") {
            return .emergency
        } else if count >= 5 || symptomNames.contains("Fever") {
            return .moderate
        } else if count >= 3 {
            return .mild
        } else {
            return .mild
        }
    }
    
    private func getSelfCareTips(for symptoms: [Symptom], severity: SymptomAnalysis.SeverityLevel) -> [String] {
        var tips: [String] = []
        
        switch severity {
        case .emergency:
            tips = ["Seek immediate medical attention", "Call emergency services", "Do not delay treatment"]
        case .severe:
            tips = ["Consult a healthcare provider promptly", "Monitor symptoms closely", "Avoid strenuous activity"]
        case .moderate:
            tips = ["Rest and stay hydrated", "Monitor temperature regularly", "Consider over-the-counter medications", "Consult a doctor if symptoms worsen"]
        case .mild:
            tips = ["Get adequate rest", "Drink plenty of fluids", "Use over-the-counter relief as needed", "Monitor your symptoms"]
        }
        
        return tips
    }
}

