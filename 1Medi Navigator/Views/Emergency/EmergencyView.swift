//
//  EmergencyView.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

struct EmergencyView: View {
    @StateObject private var viewModel = EmergencyViewModel()
    
    var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Emergency Contacts")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Local medical facilities and emergency services")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                
                // Filter buttons
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        FilterButton(
                            title: "All",
                            icon: "list.bullet",
                            isSelected: viewModel.selectedFilter == nil
                        ) {
                            viewModel.filterContacts(by: nil)
                        }
                        
                        FilterButton(
                            title: "Hospitals",
                            icon: "cross.fill",
                            isSelected: viewModel.selectedFilter == .hospital
                        ) {
                            viewModel.filterContacts(by: .hospital)
                        }
                        
                        FilterButton(
                            title: "Clinics",
                            icon: "stethoscope",
                            isSelected: viewModel.selectedFilter == .clinic
                        ) {
                            viewModel.filterContacts(by: .clinic)
                        }
                        
                        FilterButton(
                            title: "Pharmacies",
                            icon: "pills.fill",
                            isSelected: viewModel.selectedFilter == .pharmacy
                        ) {
                            viewModel.filterContacts(by: .pharmacy)
                        }
                        
                        FilterButton(
                            title: "Emergency",
                            icon: "phone.fill",
                            isSelected: viewModel.selectedFilter == .emergency
                        ) {
                            viewModel.filterContacts(by: .emergency)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 16)
                
                // Contacts list
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.contacts) { contact in
                            EmergencyContactCard(contact: contact)
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

struct FilterButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                Text(title)
            }
            .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
            .foregroundColor(isSelected ? .white : .white.opacity(0.7))
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(isSelected ? AppTheme.accentBlue : AppTheme.backgroundLight)
            .cornerRadius(20)
        }
    }
}

struct EmergencyContactCard: View {
    let contact: EmergencyContact
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: typeIcon)
                    .font(.system(size: 24))
                    .foregroundColor(AppTheme.accentBlue)
                    .frame(width: 40, height: 40)
                    .background(AppTheme.accentBlue.opacity(0.2))
                    .cornerRadius(10)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(contact.name)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Text(contact.type.rawValue)
                        .font(.system(size: 13))
                        .foregroundColor(AppTheme.accentBlue)
                }
                
                Spacer()
            }
            
            Divider()
                .background(Color.white.opacity(0.2))
            
            VStack(spacing: 8) {
                InfoRow(icon: "phone.fill", text: contact.phoneNumber)
                InfoRow(icon: "location.fill", text: contact.address)
                
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: "car.fill")
                            .font(.system(size: 12))
                            .foregroundColor(AppTheme.accentBlue)
                        Text(contact.distance)
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.8))
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "clock.fill")
                            .font(.system(size: 12))
                            .foregroundColor(AppTheme.accentBlue)
                        Text(contact.availability)
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
            }
            
            if contact.phoneNumber != "N/A" {
                Button(action: {
                    if let url = URL(string: "tel://\(contact.phoneNumber.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "").replacingOccurrences(of: "-", with: ""))") {
                        if UIApplication.shared.canOpenURL(url) {
                            UIApplication.shared.open(url)
                        }
                    }
                }) {
                    HStack {
                        Image(systemName: "phone.fill")
                        Text("Call Now")
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                    .background(AppTheme.accentBlue)
                    .cornerRadius(12)
                }
            }
        }
        .padding()
        .background(AppTheme.backgroundLight)
        .cornerRadius(16)
    }
    
    private var typeIcon: String {
        switch contact.type {
        case .hospital:
            return "cross.fill"
        case .clinic:
            return "stethoscope"
        case .pharmacy:
            return "pills.fill"
        case .emergency:
            return "phone.fill"
        }
    }
}

struct InfoRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundColor(AppTheme.accentBlue)
                .frame(width: 16)
            
            Text(text)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
            
            Spacer()
        }
    }
}

