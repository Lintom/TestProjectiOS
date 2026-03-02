//
//  ContentView.swift
//  TestProjectiOS
//
//  Created by Konstantin Kroshkin on 01.03.2026.
//  Copyright © 2026 ___ORGANIZATIONNAME___. All rights reserved.
//


import SwiftUI
import UIKit


struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()
    
    var body: some View {
        NavigationView {
            List {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                
                ForEach(Array(viewModel.articles.enumerated()), id: \.element.id) { index, article in
                    HStack {
                        Text("\(index)")
                            AsyncImage(url: URL(string: article.urlToImage ?? "")) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                // Плейсхолдер пока изображение загружается
                                Color.gray.opacity(0.3)
                            }
                            .frame(width: 60, height: 60)
                            .cornerRadius(8)
                    
                        
                        Spacer(minLength: 16)
                        
                        Text(article.title)
                            .font(.headline)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("News API")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
