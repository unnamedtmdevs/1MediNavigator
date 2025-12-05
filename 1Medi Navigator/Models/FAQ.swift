//
//  FAQ.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

struct FAQItem: Identifiable, Codable {
    let id: UUID
    let question: String
    let answer: String
    let category: String
    
    init(id: UUID = UUID(), question: String, answer: String, category: String) {
        self.id = id
        self.question = question
        self.answer = answer
        self.category = category
    }
}

