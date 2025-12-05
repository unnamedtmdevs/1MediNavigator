//
//  FAQViewModel.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import Foundation

class FAQViewModel: ObservableObject {
    @Published var faqs: [FAQItem] = []
    @Published var searchText = ""
    @Published var selectedCategory: String?
    
    private let service = FAQService.shared
    
    init() {
        loadFAQs()
    }
    
    func loadFAQs() {
        faqs = service.getAllFAQs()
    }
    
    func searchFAQs() {
        if searchText.isEmpty && selectedCategory == nil {
            faqs = service.getAllFAQs()
        } else if let category = selectedCategory {
            faqs = service.getFAQsByCategory(category)
            if !searchText.isEmpty {
                faqs = faqs.filter { faq in
                    faq.question.localizedCaseInsensitiveContains(searchText) ||
                    faq.answer.localizedCaseInsensitiveContains(searchText)
                }
            }
        } else {
            faqs = service.searchFAQs(query: searchText)
        }
    }
    
    var categories: [String] {
        service.getCategories()
    }
}

