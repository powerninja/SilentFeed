//
//  SettingView.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import SwiftUI

struct SettingView: View {
    let articles = [
        "GR IIIレビュー",
        "SwiftUI勉強中",
        "オルカン長期投資"
    ]

    var body: some View {
        NavigationStack {
            List(articles, id: \.self) { article in
                NavigationLink(destination: Text(article)) {
                    Text(article)
                }
            }
            .navigationTitle("Silent Feed")
        }
    }
}
