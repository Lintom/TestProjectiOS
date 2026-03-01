//
//  Article.swift
//  AppTestProject
//
//  Created by Konstantin Kroshkin on 01.03.2026.
//  Copyright © 2026 . All rights reserved.
//
    
// Модель для самой статьи. Должна соответствовать протоколам Codable и Identifiable.
struct Article: Codable, Identifiable {
    // Используем url как id, так как он уникален. Если nil, можно генерировать UUID.
    var id: String { url }
    let source: Source
    let author: String?
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
    let content: String?
}
