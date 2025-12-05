//
//  SymptomCheckerView.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

struct SymptomCheckerView: View {
    @StateObject private var viewModel = SymptomCheckerViewModel()
    
    var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Symptom Checker")
                            .font(.system(size: 32))
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Select your symptoms to receive insights")
                            .font(.system(size: 16))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    // Selected count
                    if viewModel.selectedCount > 0 {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(AppTheme.accentBlue)
                            Text("\(viewModel.selectedCount) symptom(s) selected")
                                .font(.system(size: 15))
                                .foregroundColor(.white.opacity(0.9))
                        }
                        .padding(.horizontal)
                    }
                    
                    // Symptoms by category
                    let categories = Dictionary(grouping: viewModel.symptoms, by: { $0.category })
                    ForEach(categories.keys.sorted(), id: \.self) { category in
                        VStack(alignment: .leading, spacing: 12) {
                            Text(category)
                                .font(.system(size: 18))
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding(.horizontal)
                            
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                                ForEach(categories[category]!) { symptom in
                                    SymptomButton(symptom: symptom) {
                                        viewModel.toggleSymptom(symptom)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // Analyze button
                    Button(action: {
                        viewModel.analyzeSymptoms()
                    }) {
                        HStack {
                            Image(systemName: "waveform.path.ecg")
                            Text("Analyze Symptoms")
                        }
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(viewModel.canAnalyze ? AppTheme.accentBlue : Color.gray)
                        .cornerRadius(16)
                    }
                    .disabled(!viewModel.canAnalyze)
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
            }
        }
        .sheet(isPresented: $viewModel.showAnalysis) {
            if let analysis = viewModel.analysis {
                AnalysisResultView(analysis: analysis) {
                    viewModel.resetAnalysis()
                }
            }
        }
    }
}

struct SymptomButton: View {
    let symptom: Symptom
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: symptom.isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(symptom.isSelected ? AppTheme.accentBlue : .white.opacity(0.5))
                
                Text(symptom.name)
                    .font(.system(size: 15))
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                
                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(symptom.isSelected ? AppTheme.accentBlue.opacity(0.2) : AppTheme.backgroundLight)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(symptom.isSelected ? AppTheme.accentBlue : Color.clear, lineWidth: 2)
                    )
            )
        }
    }
}

struct AnalysisResultView: View {
    let analysis: SymptomAnalysis
    let onDismiss: () -> Void
    
    var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Analysis Results")
                                .font(.system(size: 28))
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            HStack {
                                Circle()
                                    .fill(severityColor)
                                    .frame(width: 12, height: 12)
                                
                                Text(analysis.severity.rawValue)
                                    .font(.system(size: 16))
                                    .foregroundColor(severityColor)
                            }
                        }
                        
                        Spacer()
                    }
                    .padding()
                    
                    // Warning for emergency
                    if analysis.severity == .emergency {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.red)
                                Text("Seek Immediate Medical Attention")
                                    .font(.system(size: 16))
                                    .fontWeight(.semibold)
                                    .foregroundColor(.red)
                            }
                        }
                        .padding()
                        .background(Color.red.opacity(0.2))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    
                    // Possible conditions
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Possible Conditions")
                            .font(.system(size: 20))
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        
                        ForEach(analysis.possibleConditions) { condition in
                            VStack(alignment: .leading, spacing: 12) {
                                Text(condition.name)
                                    .font(.system(size: 18))
                                    .fontWeight(.semibold)
                                    .foregroundColor(AppTheme.accentBlue)
                                
                                Text(condition.description)
                                    .font(.system(size: 15))
                                    .foregroundColor(.white.opacity(0.8))
                                    .fixedSize(horizontal: false, vertical: true)
                                
                                if !condition.selfCareTips.isEmpty {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text("Recommendations:")
                                            .font(.system(size: 14))
                                            .fontWeight(.semibold)
                                            .foregroundColor(.white)
                                        
                                        ForEach(condition.selfCareTips, id: \.self) { tip in
                                            HStack(alignment: .top, spacing: 8) {
                                                Text("•")
                                                    .foregroundColor(AppTheme.accentBlue)
                                                Text(tip)
                                                    .font(.system(size: 14))
                                                    .foregroundColor(.white.opacity(0.8))
                                                    .fixedSize(horizontal: false, vertical: true)
                                            }
                                        }
                                    }
                                }
                            }
                            .padding()
                            .background(AppTheme.backgroundLight)
                            .cornerRadius(12)
                            .padding(.horizontal)
                        }
                    }
                    
                    // Self-care tips
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Self-Care Tips")
                            .font(.system(size: 20))
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        
                        ForEach(analysis.selfCareTips, id: \.self) { tip in
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(AppTheme.accentBlue)
                                Text(tip)
                                    .font(.system(size: 15))
                                    .foregroundColor(.white.opacity(0.9))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding()
                            .background(AppTheme.backgroundLight)
                            .cornerRadius(12)
                            .padding(.horizontal)
                        }
                    }
                    
                    // Disclaimer
                    Text("This analysis is for informational purposes only and is not a substitute for professional medical advice, diagnosis, or treatment. Always seek the advice of your physician or other qualified health provider.")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                        .padding()
                        .background(AppTheme.backgroundLight.opacity(0.5))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    
                    // Done button
                    Button(action: onDismiss) {
                        Text("Done")
                            .font(.system(size: 18))
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(AppTheme.accentBlue)
                            .cornerRadius(16)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 32)
                }
            }
        }
    }
    
    private var severityColor: Color {
        switch analysis.severity {
        case .mild:
            return .green
        case .moderate:
            return .yellow
        case .severe:
            return .orange
        case .emergency:
            return .red
        }
    }
}

