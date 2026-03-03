//
//  Untitled.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 03.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import SwiftUI

// MARK: - Исправленная версия
struct FixedDetailView: View {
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
            manager.fetchData()
            // РЕШЕНИЕ: Использование weak manager
            manager.onUpdate = { [weak manager] in
                guard let manager = manager else { return }
                print("Данные обновлены: \(manager.data)")
            }
        }
        .onDisappear {
            // Важно очищать замыкание при исчезновении
            manager.onUpdate = nil
        }
    }
}
