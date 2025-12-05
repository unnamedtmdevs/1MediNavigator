//
//  MedicationsView.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

struct MedicationsView: View {
    @StateObject private var viewModel = MedicationViewModel()
    @State private var medicationToEdit: Medication?
    
    var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Medications")
                            .font(.system(size: 32))
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("\(viewModel.activeMedications.count) active reminder(s)")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        viewModel.showAddSheet = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(AppTheme.accentBlue)
                    }
                }
                .padding()
                
                if viewModel.medications.isEmpty {
                    Spacer()
                    
                    VStack(spacing: 16) {
                        Image(systemName: "pills")
                            .font(.system(size: 80))
                            .foregroundColor(.white.opacity(0.3))
                        
                        Text("No Medications Added")
                            .font(.system(size: 20))
                            .foregroundColor(.white.opacity(0.7))
                        
                        Text("Tap + to add your first medication reminder")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.5))
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(viewModel.medications) { medication in
                                MedicationCard(
                                    medication: medication,
                                    onToggle: {
                                        viewModel.toggleActive(medication)
                                    },
                                    onEdit: {
                                        medicationToEdit = medication
                                    },
                                    onDelete: {
                                        viewModel.deleteMedication(medication)
                                    }
                                )
                            }
                        }
                        .padding()
                    }
                }
            }
        }
        .sheet(isPresented: $viewModel.showAddSheet) {
            AddMedicationView { medication in
                viewModel.addMedication(medication)
                viewModel.showAddSheet = false
            }
        }
        .sheet(item: $medicationToEdit) { medication in
            EditMedicationView(medication: medication) { updatedMedication in
                viewModel.updateMedication(updatedMedication)
                medicationToEdit = nil
            }
        }
    }
}

struct MedicationCard: View {
    let medication: Medication
    let onToggle: () -> Void
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    @State private var showDeleteConfirmation = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(medication.name)
                        .font(.system(size: 18))
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    
                    Text(medication.dosage)
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                Toggle("", isOn: Binding(
                    get: { medication.isActive },
                    set: { _ in onToggle() }
                ))
                .labelsHidden()
                .tint(AppTheme.accentBlue)
            }
            
            Divider()
                .background(Color.white.opacity(0.2))
            
            HStack(spacing: 20) {
                HStack(spacing: 6) {
                    Image(systemName: "clock")
                        .foregroundColor(AppTheme.accentBlue)
                    Text(formatTime(medication.time))
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                }
                
                HStack(spacing: 6) {
                    Image(systemName: "repeat")
                        .foregroundColor(AppTheme.accentBlue)
                    Text(medication.frequency)
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            
            if !medication.notes.isEmpty {
                Text(medication.notes)
                    .font(.system(size: 13))
                    .foregroundColor(.white.opacity(0.6))
                    .lineLimit(2)
            }
            
            HStack(spacing: 12) {
                Button(action: onEdit) {
                    HStack {
                        Image(systemName: "pencil")
                        Text("Edit")
                    }
                    .font(.system(size: 14))
                    .foregroundColor(AppTheme.accentBlue)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(AppTheme.accentBlue.opacity(0.2))
                    .cornerRadius(8)
                }
                
                Button(action: { showDeleteConfirmation = true }) {
                    HStack {
                        Image(systemName: "trash")
                        Text("Delete")
                    }
                    .font(.system(size: 14))
                    .foregroundColor(.red)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.red.opacity(0.2))
                    .cornerRadius(8)
                }
                .alert(isPresented: $showDeleteConfirmation) {
                    Alert(
                        title: Text("Delete Medication"),
                        message: Text("Are you sure you want to delete this medication reminder?"),
                        primaryButton: .destructive(Text("Delete")) {
                            onDelete()
                        },
                        secondaryButton: .cancel()
                    )
                }
            }
        }
        .padding()
        .background(AppTheme.backgroundLight)
        .cornerRadius(16)
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

struct AddMedicationView: View {
    @Environment(\.presentationMode) var presentationMode
    let onSave: (Medication) -> Void
    
    @State private var name = ""
    @State private var dosage = ""
    @State private var frequency = "Daily"
    @State private var time = Date()
    @State private var notes = ""
    
    let frequencies = ["Daily", "Twice Daily", "Three Times Daily", "Weekly", "As Needed"]
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.backgroundDark
                    .ignoresSafeArea()
                
                Form {
                    Section(header: Text("Medication Details")) {
                        TextField("Medication Name", text: $name)
                        TextField("Dosage (e.g., 500mg)", text: $dosage)
                    }
                    
                    Section(header: Text("Schedule")) {
                        Picker("Frequency", selection: $frequency) {
                            ForEach(frequencies, id: \.self) { freq in
                                Text(freq).tag(freq)
                            }
                        }
                        
                        DatePicker("Time", selection: $time, displayedComponents: .hourAndMinute)
                    }
                    
                    Section(header: Text("Notes (Optional)")) {
                        TextEditor(text: $notes)
                            .frame(height: 80)
                    }
                }
            }
            .navigationTitle("Add Medication")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(AppTheme.accentBlue)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let medication = Medication(
                            name: name,
                            dosage: dosage,
                            frequency: frequency,
                            time: time,
                            notes: notes
                        )
                        onSave(medication)
                    }
                    .foregroundColor(AppTheme.accentBlue)
                    .disabled(name.isEmpty || dosage.isEmpty)
                }
            }
        }
    }
}

struct EditMedicationView: View {
    @Environment(\.presentationMode) var presentationMode
    let medication: Medication
    let onSave: (Medication) -> Void
    
    @State private var name: String
    @State private var dosage: String
    @State private var frequency: String
    @State private var time: Date
    @State private var notes: String
    
    init(medication: Medication, onSave: @escaping (Medication) -> Void) {
        self.medication = medication
        self.onSave = onSave
        _name = State(initialValue: medication.name)
        _dosage = State(initialValue: medication.dosage)
        _frequency = State(initialValue: medication.frequency)
        _time = State(initialValue: medication.time)
        _notes = State(initialValue: medication.notes)
    }
    
    let frequencies = ["Daily", "Twice Daily", "Three Times Daily", "Weekly", "As Needed"]
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.backgroundDark
                    .ignoresSafeArea()
                
                Form {
                    Section(header: Text("Medication Details")) {
                        TextField("Medication Name", text: $name)
                        TextField("Dosage (e.g., 500mg)", text: $dosage)
                    }
                    
                    Section(header: Text("Schedule")) {
                        Picker("Frequency", selection: $frequency) {
                            ForEach(frequencies, id: \.self) { freq in
                                Text(freq).tag(freq)
                            }
                        }
                        
                        DatePicker("Time", selection: $time, displayedComponents: .hourAndMinute)
                    }
                    
                    Section(header: Text("Notes (Optional)")) {
                        TextEditor(text: $notes)
                            .frame(height: 80)
                    }
                }
            }
            .navigationTitle("Edit Medication")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(AppTheme.accentBlue)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let updatedMedication = Medication(
                            id: medication.id,
                            name: name,
                            dosage: dosage,
                            frequency: frequency,
                            time: time,
                            isActive: medication.isActive,
                            notes: notes
                        )
                        onSave(updatedMedication)
                    }
                    .foregroundColor(AppTheme.accentBlue)
                    .disabled(name.isEmpty || dosage.isEmpty)
                }
            }
        }
    }
}

