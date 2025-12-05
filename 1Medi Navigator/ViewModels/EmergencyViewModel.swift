//
//  EmergencyViewModel.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class EmergencyViewModel: ObservableObject {
    @Published var contacts: [EmergencyContact] = []
    @Published var selectedFilter: EmergencyContact.ContactType?
    
    private let service = EmergencyService.shared
    
    init() {
        loadContacts()
    }
    
    func loadContacts() {
        contacts = service.getEmergencyContacts()
    }
    
    func filterContacts(by type: EmergencyContact.ContactType?) {
        selectedFilter = type
        contacts = service.filterContacts(by: type)
    }
}

