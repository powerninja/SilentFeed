//
//  FeedView.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import SwiftUI

struct Feed: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let url: String
}

struct FeedView: View {
    @State private var showAddFeed = false
    @State private var articles: [Article] = []

    let feeds = [
        Feed(name: "NHK", url: "https://www.nhk.or.jp/rss/news/cat0.xml"),
        Feed(name: "techcrunch", url: "https://techcrunch.com/feed/"),
        Feed(name:"エンガジェット", url:"https://www.engadget.com/rss.xml"),
        Feed(name:"jet",url:"https://jetstream.blog/feed/")
    ]

    var body: some View {
        NavigationStack {
            List(feeds) { feed in
                NavigationLink(feed.name) {
                    ArticleListView(feed: feed)
                }
            }
            .navigationTitle("Silent Feed")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddFeed = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddFeed) {
                AddFeedView()
            }
        }
    }
}
