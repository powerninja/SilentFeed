//
//  ContentView.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
// 記事、ポッドキャスト、youtubeの要約→ローカルで要約する想定
// 一週間のまとめ昨日
// サイトのfaviconを表示する
// https://jetstream.blog/

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            FeedView().tabItem{Label("フィード",systemImage: "list.bullet")}
            FavoriteView().tabItem{Label("お気に入り",systemImage: "star")}
            SettingView().tabItem{Label("設定",systemImage: "gear")}
            
        }
    }
}

#Preview {
    ContentView()
}

