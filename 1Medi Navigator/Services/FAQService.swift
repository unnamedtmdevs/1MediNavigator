//
//  FAQService.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class FAQService {
    static let shared = FAQService()
    
    private init() {}
    
    func getAllFAQs() -> [FAQItem] {
        return [
            FAQItem(
                question: "What should I do if I have a fever?",
                answer: "A fever is generally defined as a body temperature above 100.4°F (38°C). Rest, stay hydrated, and use over-the-counter fever reducers like acetaminophen or ibuprofen. Seek medical attention if fever exceeds 103°F (39.4°C) or persists for more than 3 days.",
                category: "General Health"
            ),
            FAQItem(
                question: "How can I prevent the common cold?",
                answer: "Wash your hands frequently with soap and water, avoid touching your face, maintain a healthy diet rich in vitamins, get adequate sleep, exercise regularly, and avoid close contact with people who are sick.",
                category: "Prevention"
            ),
            FAQItem(
                question: "When should I go to the emergency room?",
                answer: "Seek emergency care for: chest pain, difficulty breathing, severe bleeding, suspected stroke symptoms (facial drooping, arm weakness, speech difficulty), severe abdominal pain, high fever with rash, or sudden severe headache.",
                category: "Emergency"
            ),
            FAQItem(
                question: "How much water should I drink daily?",
                answer: "General recommendation is about 8 glasses (64 ounces) of water per day, but individual needs vary based on activity level, climate, and health conditions. Listen to your body and drink when thirsty.",
                category: "Wellness"
            ),
            FAQItem(
                question: "What is a normal blood pressure range?",
                answer: "Normal blood pressure is generally below 120/80 mmHg. Elevated is 120-129/<80, Stage 1 hypertension is 130-139/80-89, and Stage 2 is ≥140/≥90. Consult your doctor for personalized guidance.",
                category: "Vital Signs"
            ),
            FAQItem(
                question: "How can I improve my sleep quality?",
                answer: "Maintain a consistent sleep schedule, create a relaxing bedtime routine, keep your bedroom cool and dark, avoid screens before bed, limit caffeine and alcohol, and exercise regularly but not close to bedtime.",
                category: "Wellness"
            ),
            FAQItem(
                question: "What are signs of dehydration?",
                answer: "Common signs include dark yellow urine, dry mouth, fatigue, dizziness, reduced urine output, and increased thirst. Severe dehydration can cause rapid heartbeat and confusion. Drink fluids immediately and seek medical care if severe.",
                category: "General Health"
            ),
            FAQItem(
                question: "Should I use antibiotics for a cold?",
                answer: "No, antibiotics are ineffective against viruses that cause colds. They only work against bacterial infections. Overuse of antibiotics can lead to antibiotic resistance. Rest, fluids, and over-the-counter symptom relief are recommended.",
                category: "Medications"
            ),
            FAQItem(
                question: "How do I know if I have the flu or a cold?",
                answer: "Flu symptoms typically come on suddenly and include high fever, body aches, extreme fatigue, and dry cough. Cold symptoms develop gradually and are usually milder, including runny nose, sore throat, and sneezing.",
                category: "General Health"
            ),
            FAQItem(
                question: "What should be in a first aid kit?",
                answer: "Essential items include adhesive bandages, sterile gauze pads, adhesive tape, antiseptic wipes, antibiotic ointment, pain relievers, scissors, tweezers, thermometer, disposable gloves, and emergency contact numbers.",
                category: "Emergency"
            ),
            FAQItem(
                question: "How often should I see a doctor?",
                answer: "Annual check-ups are recommended for most adults. Children and seniors may need more frequent visits. Schedule appointments when you have concerning symptoms, need medication refills, or have chronic conditions requiring monitoring.",
                category: "General Health"
            ),
            FAQItem(
                question: "What is a healthy heart rate?",
                answer: "A normal resting heart rate for adults ranges from 60 to 100 beats per minute. Athletes may have lower rates (40-60 bpm). Consult a doctor if your resting heart rate is consistently outside the normal range.",
                category: "Vital Signs"
            )
        ]
    }
    
    func searchFAQs(query: String) -> [FAQItem] {
        let allFAQs = getAllFAQs()
        if query.isEmpty {
            return allFAQs
        }
        return allFAQs.filter { faq in
            faq.question.localizedCaseInsensitiveContains(query) ||
            faq.answer.localizedCaseInsensitiveContains(query) ||
            faq.category.localizedCaseInsensitiveContains(query)
        }
    }
    
    func getFAQsByCategory(_ category: String) -> [FAQItem] {
        return getAllFAQs().filter { $0.category == category }
    }
    
    func getCategories() -> [String] {
        let allCategories = getAllFAQs().map { $0.category }
        return Array(Set(allCategories)).sorted()
    }
}

