//
//  Untitled.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 03.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import SwiftUI

// MARK: - DetailView с проблемой
struct DetailView: View {
    @ObservedObject var manager: DataManager
    @SwiftUI.Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Text("Детальный экран")
            List(manager.data, id: \.self) { item in
                Text(item)
            }
            Button("Закрыть") {
                dismiss()
            }
        }
        .onAppear {
            // ПРОБЛЕМА: Сильная ссылка на self в замыкании
            manager.onUpdate = {
                // Этот замыкание захватывает self сильно
                print("Данные обновлены: \(self.manager.data)")
            }
            manager.fetchData()
        }
    }
}
