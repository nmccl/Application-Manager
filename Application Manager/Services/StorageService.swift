//
//  StorageService.swift
//  Application Manager
//
//  Created by Noah McClung on 3/17/26.
//


class StorageService {
    static let key = "job_apps"

    static func save(_ apps: [JobApplication]) {
        if let data = try? JSONEncoder().encode(apps) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    static func load() -> [JobApplication] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let apps = try? JSONDecoder().decode([JobApplication].self, from: data)
        else { return [] }

        return apps
    }
}