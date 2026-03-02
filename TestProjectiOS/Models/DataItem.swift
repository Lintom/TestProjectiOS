//
//  DataItem.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 02.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import Foundation
import SwiftUI

final class DataItem: Identifiable, ObservableObject {
    let id: UUID
    let title: String
    let date: Date
    let type: ItemType
    let priority: Int
    let score: Int
    let metadata: [String: Any]
    
    @Published var isFavorite: Bool
    @Published var lastAccessed: Date
    
    
    private var _formattedDate: String?
    var formattedDate: String {
        if let cached = _formattedDate {
            return cached
        }
        let formatted = DateFormatterCache.shared.mediumStyleFormatter.string(from: date)
        _formattedDate = formatted
        return formatted
    }
    
    private var _relativeDate: String?
    var relativeDate: String {
        if let cached = _relativeDate {
            return cached
        }
        let formatted = DateFormatterCache.shared.relativeStyleFormatter.string(from: date)
        _relativeDate = formatted
        return formatted
    }
    
    
    var displayPriority: String {
        switch priority {
        case 0...3: return "Low"
        case 4...7: return "Medium"
        case 8...10: return "High"
        default: return "Unknown"
        }
    }
    
    var rating: Int {
        // Нормализация score от 0 до 100 в рейтинг 1-5
        let normalized = Double(score) / 20.0
        return min(5, max(1, Int(normalized.rounded())))
    }
    
    var iconName: String {
        type.iconName
    }
    
    var color: Color {
        type.defaultColor.opacity(Double(priority) / 10.0)
    }
    
    // MARK: - Initialization
    init(
        id: UUID = UUID(),
        title: String,
        date: Date = Date(),
        type: ItemType = .document,
        priority: Int = 5,
        score: Int = 50,
        metadata: [String: Any] = [:],
        isFavorite: Bool = false
    ) {
        self.id = id
        self.title = title
        self.date = date
        self.type = type
        self.priority = min(10, max(0, priority))
        self.score = min(100, max(0, score))
        self.metadata = metadata
        self.isFavorite = isFavorite
        self.lastAccessed = Date()
    }
    
    // MARK: - Factory Methods
    static func createRandom() -> DataItem {
        let types = ItemType.allCases
        let randomType = types.randomElement() ?? .document
        
        return DataItem(
            title: "Item \(Int.random(in: 1...1000))",
            date: Date().addingTimeInterval(-Double.random(in: 0...86400 * 30)),
            type: randomType,
            priority: Int.random(in: 1...10),
            score: Int.random(in: 0...100),
            isFavorite: Bool.random()
        )
    }
    
    static func createSampleItems(count: Int) -> [DataItem] {
        return (0..<count).map { _ in createRandom() }
    }
}


enum ItemType: String, CaseIterable {
    case folder = "folder"
    case document = "doc"
    case image = "photo"
    case video = "video"
    case archive = "archivebox"
    
    var iconName: String {
        switch self {
        case .folder: return "folder"
        case .document: return "doc"
        case .image: return "photo"
        case .video: return "video"
        case .archive: return "archivebox"
        }
    }
    
    var defaultColor: Color {
        switch self {
        case .folder: return .blue
        case .document: return .gray
        case .image: return .green
        case .video: return .purple
        case .archive: return .orange
        }
    }
}

