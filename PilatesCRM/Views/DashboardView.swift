//
//  DashboardView.swift
//  PilatesCRM
//
//  Created by Gulcin on 31.05.2026.
//

import SwiftUI
import SwiftData
import Charts
struct DashboardView: View {
    @Query private var clients: [Client]
    
    var activeClientsCount: Int {
        clients.filter { $0.usedSessions < $0.totalSessions }.count
    }
    
    var totalSessionsGiven: Int {
        clients.reduce(0) { $0 + $1.usedSessions }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    HStack(spacing: 15) {
                        StatCard(title: "Active Clients", value: "\(activeClientsCount)", icon: "person.2.fill")
                        StatCard(title: "Total Sessions", value: "\(totalSessionsGiven)", icon: "figure.pilates")
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading) {
                        Text("Session Usage Overview")
                            .font(.headline)
                            .padding(.bottom, 5)
                        
                        Chart {
                            ForEach(clients) { client in
                                BarMark(
                                    x: .value("Client", client.name),
                                    y: .value("Used Sessions", client.usedSessions)
                                )
                                .foregroundStyle(Color("BrandPink").gradient)
                                .cornerRadius(4)
                            }
                        }
                        .frame(height: 250)
                    }
                    .padding()
                    .background(Color(UIColor.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    .padding(.horizontal)
                    
                }
                .padding(.top)
            }
            .navigationTitle("Dashboard")
        }
    }
}

struct StatCard: View {
    var title: String
    var value: String
    var icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(Color("BrandPink"))
                    .font(.title2)
                Spacer()
            }
            Text(value)
                .font(.system(size: 32, weight: .bold, design: .rounded))
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .cornerRadius(15)
    }
}
