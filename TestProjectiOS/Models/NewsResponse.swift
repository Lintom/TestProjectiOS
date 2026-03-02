//
//  NewsResponse.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 01.03.2026.
//  Copyright © 2026 . All rights reserved.
//
    

// Модель для всего ответа от сервера
struct NewsResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}
