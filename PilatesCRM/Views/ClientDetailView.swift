//
//  ClientDetailView.swift
//  PilatesCRM
//
//  Created by gülçin çetin on 27.04.2026.
//

import SwiftUI
import SwiftData

struct ClientDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var client: Client
    var viewModel: ClientViewModel

    var body: some View {
        Form {
            Section("Personal Information") {
                Text("Phone: \(client.phone)")
                Text("Package: \(client.membershipType)")
                Text("Enrolled: \(client.enrollmentDate.formatted(date: .abbreviated, time: .omitted))")
            }
            
            Section("Session Status (\(client.usedSessions)/\(client.totalSessions))") {
                ProgressView(value: Double(client.usedSessions), total: Double(client.totalSessions))
                    .tint(client.usedSessions >= client.totalSessions ? .red : Color("BrandPink"))
                
                Button(action: {
                    withAnimation {
                        viewModel.addSession(context: modelContext, to: client, sessionType: "Reformer")
                    }
                }) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Log Session (Attended)")
                    }
                    .foregroundColor(client.usedSessions >= client.totalSessions ? .gray : Color("BrandPink"))
                }
                .disabled(client.usedSessions >= client.totalSessions)
            }
            
            Section("Session History") {
                if let sessions = client.sessions, !sessions.isEmpty {
                    List {
                        ForEach(sessions.sorted(by: { $0.date > $1.date })) { session in
                            HStack {
                                Text(session.type)
                                Spacer()
                                Text(session.date.formatted(date: .abbreviated, time: .shortened))
                                    .foregroundColor(.secondary)
                                    .font(.caption)
                            }
                        }
                    }
                } else {
                    Text("No sessions logged yet.")
                        .foregroundColor(.secondary)
                        .italic()
                }
            }
        }
        .navigationTitle(client.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
