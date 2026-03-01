//
//  Item.swift
//  AppTestProject
//
//  Created by Konstantin Kroshkin on 01.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import SwiftUICore
import Foundation
    

struct Item: Identifiable {
    let id: UUID = UUID()
    let name: String
    let icon: String
    let color: Color
}
