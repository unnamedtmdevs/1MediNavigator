//
//  EmergencyService.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class EmergencyService {
    static let shared = EmergencyService()
    
    private init() {}
    
    func getEmergencyContacts() -> [EmergencyContact] {
        return [
            EmergencyContact(
                name: "City General Hospital",
                type: .hospital,
                phoneNumber: "911",
                address: "123 Medical Center Drive",
                distance: "1.2 miles",
                availability: "24/7 Emergency"
            ),
            EmergencyContact(
                name: "St. Mary's Medical Center",
                type: .hospital,
                phoneNumber: "(555) 123-4567",
                address: "456 Healthcare Blvd",
                distance: "2.5 miles",
                availability: "24/7 Emergency"
            ),
            EmergencyContact(
                name: "Quick Care Clinic",
                type: .clinic,
                phoneNumber: "(555) 234-5678",
                address: "789 Wellness Street",
                distance: "0.8 miles",
                availability: "Mon-Sat 8AM-8PM"
            ),
            EmergencyContact(
                name: "Family Health Clinic",
                type: .clinic,
                phoneNumber: "(555) 345-6789",
                address: "321 Primary Care Ave",
                distance: "1.5 miles",
                availability: "Mon-Fri 9AM-5PM"
            ),
            EmergencyContact(
                name: "24/7 Pharmacy Plus",
                type: .pharmacy,
                phoneNumber: "(555) 456-7890",
                address: "147 Medication Lane",
                distance: "0.5 miles",
                availability: "24/7"
            ),
            EmergencyContact(
                name: "Community Pharmacy",
                type: .pharmacy,
                phoneNumber: "(555) 567-8901",
                address: "258 Prescription Road",
                distance: "1.1 miles",
                availability: "Mon-Sat 9AM-9PM"
            ),
            EmergencyContact(
                name: "Emergency Medical Services",
                type: .emergency,
                phoneNumber: "911",
                address: "Emergency Dispatch",
                distance: "N/A",
                availability: "24/7 Emergency"
            ),
            EmergencyContact(
                name: "Poison Control Center",
                type: .emergency,
                phoneNumber: "1-800-222-1222",
                address: "National Hotline",
                distance: "N/A",
                availability: "24/7 Hotline"
            )
        ]
    }
    
    func filterContacts(by type: EmergencyContact.ContactType?) -> [EmergencyContact] {
        let allContacts = getEmergencyContacts()
        guard let type = type else {
            return allContacts
        }
        return allContacts.filter { $0.type == type }
    }
}

