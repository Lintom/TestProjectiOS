//
//  RetainCycleExampleView.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 03.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import SwiftUI
    
struct RetainCycleExampleView: View {
    @StateObject private var manager = DataManager()
    @State private var isDetailPresented = false
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Главный экран")
                Button("Показать детали") {
                    isDetailPresented = true
                }
            }
            .sheet(isPresented: $isDetailPresented) {
                // Здесь может возникнуть retain cycle
                DetailView(manager: manager)
            }
        }
    }
}
