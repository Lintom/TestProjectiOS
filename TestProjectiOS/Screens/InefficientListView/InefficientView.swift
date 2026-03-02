//
//  InefficientListView.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 02.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import SwiftUI
    
struct InefficientView: View {
    @StateObject private var viewModel = InefficientViewModel()
    @State private var searchText = ""
    
    var body: some View {
        List(viewModel.items) { item in
            HStack {
                // ❌ Тяжелые вычисления в body
                Image(systemName: self.getIconName(for: item))
                    .frame(width: 50, height: 50)
                    .background(self.computeColor(for: item))
                
                VStack(alignment: .leading) {
                    Text(item.title)
                        .font(.headline)
                    // ❌ Форматирование даты при каждом обновлении
                    Text(self.formatDate(item.date))
                        .font(.caption)
                }
                
                Spacer()
                
                // ❌ Сложные вычисления рейтинга
                StarRatingView(rating: self.computeRating(item))
                    .frame(width: 80)
            }
            .padding()
        }
        .searchable(text: $searchText)
    }
    
    // ❌ Тяжелые методы, вызываемые при каждом обновлении
    private func getIconName(for item: DataItem) -> String {
        // CPU-интенсивная логика
        usleep(1000) // Имитация тяжелых вычислений
        return item.type == .folder ? "folder" : "doc"
    }
    
    private func computeColor(for item: DataItem) -> Color {
        // Тяжелые вычисления цвета
        usleep(500)
        return item.priority > 5 ? .red : .blue
    }
    
    private func formatDate(_ date: Date) -> String {
        // Создание DateFormatter каждый раз
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
    private func computeRating(_ item: DataItem) -> Int {
        // Сложные вычисления
        usleep(800)
        return item.score / 10
    }
}
