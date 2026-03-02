//
//  OptimizedView.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 02.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import SwiftUI
    
struct OptimizedView: View {
    @StateObject private var viewModel = OptimizedViewModel()
    @State private var searchText = ""
    
    var body: some View {
        List(viewModel.items) { item in
            OptimizedRowView(item: item)
        }
        .searchable(text: $searchText)
    }
}

// ✅ Вынесение в отдельную View для изоляции обновлений
struct OptimizedRowView: View {
    let item: DataItem
    
    // ✅ Кеширование результатов
    @State private var cachedIcon: String?
    @State private var cachedColor: Color?
    @State private var cachedRating: Int?
    
    var body: some View {
        HStack {
            Image(systemName: cachedIcon ?? "doc")
                .frame(width: 50, height: 50)
                .background(cachedColor ?? .blue)
            
            VStack(alignment: .leading) {
                Text(item.title)
                    .font(.headline)
                // ✅ Использование кешированной даты
                Text(item.formattedDate)
                    .font(.caption)
            }
            
            Spacer()
            
            // ✅ Кешированный рейтинг
            StarRatingView(rating: cachedRating ?? 0)
                .frame(width: 80)
        }
        .padding()
        .onAppear {
            // ✅ Вычисления только при появлении
            cachedIcon = IconCache.shared.getIcon(for: item)
            cachedColor = ColorCache.shared.getColor(for: item)
            cachedRating = RatingCache.shared.getRating(for: item)
        }
    }
}

// ✅ Кеширование иконок
class IconCache {
    static let shared = IconCache()
    private var cache: [String: String] = [:]
    private let queue = DispatchQueue(label: "icon.cache")
    
    func getIcon(for item: DataItem) -> String {
        queue.sync {
            let key = "\(item.id)-\(item.type.rawValue)"
            if let cached = cache[key] {
                return cached
            }
            let icon = computeIcon(for: item)
            cache[key] = icon
            return icon
        }
    }
    
    private func computeIcon(for item: DataItem) -> String {
        // Легкие вычисления
        return item.type == .folder ? "folder" : "doc"
    }
}

class ColorCache {
    static let shared = ColorCache()
    private var cache: [String: Color] = [:]
    private let queue = DispatchQueue(label: "color.cache", attributes: .concurrent)
    
    func getColor(for item: DataItem) -> Color {
        queue.sync {
            let key = "\(item.id)-\(item.priority)"
            if let cached = cache[key] {
                return cached
            }
            let color = computeColor(for: item)
            cache[key] = color
            return color
        }
    }
    
    private func computeColor(for item: DataItem) -> Color {
        var color = item.color
        
        // Модифицируем цвет на основе рейтинга
        if item.rating >= 4 {
            color = color.opacity(1.0)
        } else if item.rating <= 2 {
            color = color.opacity(0.5)
        }
        
        return color
    }
    
    func clearCache() {
        queue.async(flags: .barrier) {
            self.cache.removeAll()
        }
    }
}

class RatingCache {
    static let shared = RatingCache()
    private var cache: [String: Int] = [:]
    private let queue = DispatchQueue(label: "rating.cache", attributes: .concurrent)
    
    func getRating(for item: DataItem) -> Int {
        queue.sync {
            let key = "\(item.id)-\(item.score)"
            if let cached = cache[key] {
                return cached
            }
            let rating = computeRating(for: item)
            cache[key] = rating
            return rating
        }
    }
    
    private func computeRating(for item: DataItem) -> Int {
        // Сложные вычисления рейтинга
        var rating = item.rating
        
        // Корректировка на основе времени
        let daysSinceLastAccess = Calendar.current.dateComponents([.day], from: item.lastAccessed, to: Date()).day ?? 0
        if daysSinceLastAccess < 7 {
            rating += 1
        }
        
        // Корректировка на основе приоритета
        if item.priority > 7 {
            rating += 1
        }
        
        return min(5, rating)
    }
    
    func clearCache() {
        queue.async(flags: .barrier) {
            self.cache.removeAll()
        }
    }
}

// ✅ Equatable для предотвращения лишних обновлений
extension DataItem: Equatable {
    static func == (lhs: DataItem, rhs: DataItem) -> Bool {
        lhs.id == rhs.id &&
        lhs.title == rhs.title &&
        lhs.date == rhs.date &&
        lhs.score == rhs.score
    }
}
