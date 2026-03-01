//
//  Environment.swift
//  AppTestProject
//
//  Created by Konstantin Kroshkin on 02.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import Foundation


public enum Environment {
    enum Keys {
        static let apiKey = "API_KEY"
    }
    
    private static let infoDictionary: [String: Any] = {
        guard let dict = Bundle.main.infoDictionary else {
            fatalError("plist file not found")
        }
        return dict
    }()
    
    static let apiKey: String = {
        guard let apiKeyString = Environment.infoDictionary[Keys.apiKey] as? String else {
            fatalError("API_KEY not found in Info.plist")
        }
        return apiKeyString
    }()
}
