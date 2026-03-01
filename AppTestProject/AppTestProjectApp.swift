//
//  AppTestProjectApp.swift
//  AppTestProject
//
//  Created by Konstantin Kroshkin on 01.03.2026.
//  Copyright © 2026 ___ORGANIZATIONNAME___. All rights reserved.
//


import SwiftUI

@main
struct AppTestProjectApp: App {
    
    init() {
#if DEBUG
        print("🔧 Debug mode: API Key: \(Environment.apiKey)")
#endif
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
