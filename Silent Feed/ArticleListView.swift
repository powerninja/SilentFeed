//
//  ArticleListView.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import SwiftUI

struct ArticleListView: View {
    let feed: Feed
    @State private var articles: [Article] = []

    var body: some View {
        List(articles) { article in
            NavigationLink {
                ArticleDetailView(article: article)
            } label: {
                Text(article.title)
            }
        }
        .navigationTitle(feed.name)
        .task {
            await loadRSS()
        }
    }

    func loadRSS() async {
        let fetcher = RSSFetcher()
        let parser = RSSParser()

        do {
            let data = try await fetcher.fetch(from: feed.url)
            articles = parser.parse(data: data)
        } catch {
            print("RSS失敗", error)
        }
    }
}
