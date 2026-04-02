//
//  SettingsView.swift
//  CaloriesAI
//
//  Created by Noah McClung on 1/22/26.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject var settings: SettingsModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Settings")
                .font(.system(size: 38, weight: .heavy))
                .foregroundStyle(colorScheme == .dark ? .white : .black)
                .padding(.top, 34)
                .padding(.leading, 30)
                .padding(.bottom, 10)

            List {
                NavigationLink("App Settings") {
                    AppSettingsView(isEditing: false, onSave: {}, onCancel: {})
                        .environmentObject(settings)
                        .navigationTitle("App Settings")
                }.padding(.leading)
                NavigationLink("Appearance") {
                    AppearanceSettingsView()
                        .environmentObject(settings)
                        .navigationTitle("Appearance")
                }.padding(.leading)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .background(
            Color(.systemBackground)
                .ignoresSafeArea()
        )
    }
}


