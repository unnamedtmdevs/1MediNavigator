//
//  MedicationViewModel.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class MedicationViewModel: ObservableObject {
    @Published var medications: [Medication] = []
    @Published var showAddSheet = false
    
    private let service = MedicationService.shared
    
    init() {
        loadMedications()
    }
    
    func loadMedications() {
        medications = service.loadMedications()
    }
    
    func addMedication(_ medication: Medication) {
        medications.append(medication)
        saveMedications()
    }
    
    func updateMedication(_ medication: Medication) {
        if let index = medications.firstIndex(where: { $0.id == medication.id }) {
            medications[index] = medication
            saveMedications()
        }
    }
    
    func deleteMedication(_ medication: Medication) {
        service.deleteMedication(medication, from: &medications)
        loadMedications()
    }
    
    func toggleActive(_ medication: Medication) {
        if let index = medications.firstIndex(where: { $0.id == medication.id }) {
            medications[index].isActive.toggle()
            saveMedications()
        }
    }
    
    private func saveMedications() {
        service.saveMedications(medications)
    }
    
    var activeMedications: [Medication] {
        medications.filter { $0.isActive }
    }
}

