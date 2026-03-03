//
//  DataManager.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 03.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import Foundation

class DataManager: ObservableObject {
    @Published var data: [String] = []
    var onUpdate: (() -> Void)?
    
    func fetchData() {
        // Симуляция загрузки данных
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.data = ["Item 1", "Item 2", "Item 3"]
            self?.onUpdate?()
        }
    }
    
    deinit {
        print("DataManager deinit")
    }
}
