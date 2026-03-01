//
//  ContentViewЬщвуд.swift
//  AppTestProject
//
//  Created by Konstantin Kroshkin on 01.03.2026.
//  Copyright © 2026 . All rights reserved.
//

import Foundation
import UIKit


class ContentViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var items: [Item] = []
    
    init() {
        fetchNews()
    }
    
    func fetchNews() {
        isLoading = true
        
        let apikey = Environment.apiKey
        
        guard let url = URL(string: "https://newsapi.org/v2/everything?q=tesla&from=2026-02-01&sortBy=publishedAt&apiKey=\(apikey)")
        else {
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                print("error?.localizedDescription \(error?.localizedDescription)")
                if let data = data {
                    do {
                        let newsResponse = try JSONDecoder().decode(NewsResponse.self, from: data)
                        self.articles = newsResponse.articles
                    } catch {
                        print("Ошибка декодирования: \(error)")
                    }
                }
                self.isLoading = false
            }
        }.resume()
    }
    
    func getImageData(url: String?) -> Data? {
        if let url = URL(string: url ?? "") {
            return try? Data(contentsOf: url)
        }
        return nil
    }
    
    func getUIImage() -> UIImage? {
        return UIImage(named: "")
    }
    
    func fetchItems() {
        isLoading = true
        // Имитация загрузки данных
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.items = [
                Item(name: "Фотографии", icon: "photo", color: .blue),
                Item(name: "Музыка", icon: "music.note", color: .red),
                Item(name: "Видео", icon: "video", color: .green),
                Item(name: "Документы", icon: "doc", color: .orange),
                Item(name: "Настройки", icon: "gear", color: .gray)
            ]
            self.isLoading = false
        }
    }
}
