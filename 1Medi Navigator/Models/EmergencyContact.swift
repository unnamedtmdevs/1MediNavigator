//
//  EmergencyContact.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

struct EmergencyContact: Identifiable, Codable {
    let id: UUID
    let name: String
    let type: ContactType
    let phoneNumber: String
    let address: String
    let distance: String
    let availability: String
    
    enum ContactType: String, Codable {
        case hospital = "Hospital"
        case clinic = "Clinic"
        case pharmacy = "Pharmacy"
        case emergency = "Emergency Services"
    }
    
    init(id: UUID = UUID(), name: String, type: ContactType, phoneNumber: String, address: String, distance: String, availability: String) {
        self.id = id
        self.name = name
        self.type = type
        self.phoneNumber = phoneNumber
        self.address = address
        self.distance = distance
        self.availability = availability
    }
}

