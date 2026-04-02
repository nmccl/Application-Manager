//
//  AppearanceSettingsView.swift
//  CaloriesAI
//
//  Created by Noah McClung on 1/22/26.
//

import SwiftUI

struct AppearanceSettingsView: View {
    @EnvironmentObject var settings: SettingsModel
    var body: some View {
        Form {
            Section("Appearance") {
                Picker("Color Scheme", selection: $settings.preferredScheme) {
                    ForEach(ColorSchemeOption.allCases) { option in
                        Text(option.displayName).tag(option)
                    }
                }
            }
        }
    }
}
