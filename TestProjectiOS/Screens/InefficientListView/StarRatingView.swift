//
//  StarRatingView.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 02.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import SwiftUI
    
struct StarRatingView: View {
    let rating: Int
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(1...5, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .font(.caption)
                    .foregroundColor(.yellow)
            }
        }
    }
}
