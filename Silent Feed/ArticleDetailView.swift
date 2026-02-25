//
//  ArticleDetailView.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import SwiftUI

struct ArticleDetailView: View {

    let article: Article
    @State private var showWeb = false

    var body: some View {
        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                Text(article.title)
                    .font(.title2)
                    .bold()

                if let imageURL = article.imageURL,
                   let url = URL(string: imageURL) {

                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(height: 200)
                    .clipped()
                    .cornerRadius(12)
                }

                Text(article.summary ?? "要約なし")
                    .font(.body)
                    .foregroundStyle(.secondary)

                Button {
                    showWeb = true
                } label: {
                    Label("元の記事を読む", systemImage: "arrow.up.right.square")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top)
            }
            .padding()
        }
        .navigationTitle("記事")
        .sheet(isPresented: $showWeb) {
            SafariView(url: URL(string: article.link)!)
        }
    }
}
