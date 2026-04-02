//
//  ContentView.swift
//  Application Manager
//
//  Created by Noah McClung on 3/17/26.
//

import SwiftUI
import Combine


enum ColorSchemeOption: String, CaseIterable, Identifiable {
    case system
    case light
    case dark
    var id: String { rawValue }
    var displayName: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
    var scheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

class SettingsModel: ObservableObject {
    @Published var calorieGoal: Int = 0
    @Published var todaysCalories: Int = 0
    @Published var inputCalories: String = ""
    @Published var preferredScheme: ColorSchemeOption = .system
}

struct ContentView: View {
    @StateObject private var settings = SettingsModel()
    
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
                    .environmentObject(settings)
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
        }
    }
}

#Preview {
    ContentView()
}
