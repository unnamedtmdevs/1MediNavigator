//
//  SymptomCheckerViewModel.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class SymptomCheckerViewModel: ObservableObject {
    @Published var symptoms: [Symptom] = []
    @Published var analysis: SymptomAnalysis?
    @Published var showAnalysis = false
    
    private let service = SymptomService.shared
    
    init() {
        loadSymptoms()
    }
    
    func loadSymptoms() {
        symptoms = service.getAvailableSymptoms()
    }
    
    func toggleSymptom(_ symptom: Symptom) {
        if let index = symptoms.firstIndex(where: { $0.id == symptom.id }) {
            symptoms[index].isSelected.toggle()
        }
    }
    
    func analyzeSymptoms() {
        let selectedSymptoms = symptoms.filter { $0.isSelected }
        guard !selectedSymptoms.isEmpty else { return }
        
        analysis = service.analyzeSymptoms(symptoms)
        showAnalysis = true
    }
    
    func resetAnalysis() {
        symptoms = service.getAvailableSymptoms()
        analysis = nil
        showAnalysis = false
    }
    
    var selectedCount: Int {
        symptoms.filter { $0.isSelected }.count
    }
    
    var canAnalyze: Bool {
        selectedCount > 0
    }
}

