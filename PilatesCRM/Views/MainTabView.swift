//
//  MainTabView.swift
//  PilatesCRM
//
//  Created by Gulcin on 31.05.2026.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "chart.bar.fill")
                }
            
            ClientsView()
                .tabItem {
                    Label("Clients", systemImage: "person.crop.circle.fill")
                }
        }
        .preferredColorScheme(.dark)
        .tint(Color("BrandPink"))
    }
}
