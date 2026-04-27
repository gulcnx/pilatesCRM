//
//  AddClientView.swift
//  PilatesCRM
//
//  Created by gülçin çetin on 27.04.2026.
//

import SwiftUI
import SwiftData

struct AddClientView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var viewModel: ClientViewModel
    
    @State private var name = ""
    @State private var phone = ""
    @State private var membershipType = "10 Reformer Sessions"
    @State private var totalSessions = 10
    
    let membershipOptions = ["10 Reformer Sessions", "20 Reformer Sessions", "10 Mat Sessions", "20 Mat Sessions", "Private Session"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Client Details") {
                    TextField("Full Name", text: $name)
                    TextField("Phone Number", text: $phone)
                        .keyboardType(.phonePad)
                }
                
                Section("Package Details") {
                    Picker("Package Type", selection: $membershipType) {
                        ForEach(membershipOptions, id: \.self) { option in
                            Text(option)
                        }
                    }
                    
                    Stepper("Total Sessions: \(totalSessions)", value: $totalSessions, in: 1...50)
                }
            }
            .navigationTitle("New Client")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.addClient(context: modelContext, name: name, phone: phone, membershipType: membershipType, totalSessions: totalSessions)
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
        // Bu ekranın da global temaya uyması için
        .preferredColorScheme(.dark)
        .tint(Color("BrandPink"))
    }
}
