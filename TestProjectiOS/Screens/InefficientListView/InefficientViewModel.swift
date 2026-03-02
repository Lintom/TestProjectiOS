//
//  InefficientViewModel.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 02.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import Foundation


class InefficientViewModel: ObservableObject {
    @Published var items: [DataItem] = []
    
    init () {
        items = DataItem.createSampleItems(count: 100)
    }
}
