//
//  ContentView.swift
//  PilatesCRM
//
//  Created by gülçin çetin on 30.03.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Client.enrollmentDate, order: .reverse) private var clients: [Client]
    
    @State private var viewModel = ClientViewModel()
    @State private var showingAddClient = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(clients) { client in
                    NavigationLink(destination: ClientDetailView(client: client, viewModel: viewModel)) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(client.name)
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            HStack {
                                Text("\(client.membershipType) • \(client.phone)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                
                                Spacer()
                                
                                Text("\(client.usedSessions)/\(client.totalSessions)")
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    // Paket bittiyse kırmızı, bitmediyse marka pembemiz
                                    .foregroundColor(client.usedSessions >= client.totalSessions ? .red :  Color("BrandPink"))
                            }
                        }
                    }
                }
                .onDelete(perform: deleteClients)
            }
            .navigationTitle("Clients")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button(action: { showingAddClient = true }) {
                        Label("Add New", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddClient) {
                AddClientView(viewModel: viewModel)
            }
        }
        // Tüm uygulamayı Karanlık Moda ve Pembe temaya zorluyoruz
        .preferredColorScheme(.dark)
        .tint(Color("BrandPink"))
    }

    private func deleteClients(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                viewModel.deleteClient(context: modelContext, client: clients[index])
            }
        }
    }
}
