//
//  Article.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import Foundation

struct Article: Identifiable, Hashable, Codable {

    let id: UUID
    var title: String
    var link: String
    var pubDate: Date?
    var summary: String?        // NaturalLanguageで要約
    var sourceName: String?     // RSSのサイト名
    var audioURL: String?       // Podcast用
    var youtubeID: String?      // YouTube用
    var imageURL: String? // 画像

    init(
        id: UUID = UUID(),
        title: String,
        link: String,
        pubDate: Date? = nil,
        summary: String? = nil,
        sourceName: String? = nil,
        audioURL: String? = nil,
        youtubeID: String? = nil,
        imageURL: String? = nil
    ) {
        self.id = id
        self.title = title
        self.link = link
        self.pubDate = pubDate
        self.summary = summary
        self.sourceName = sourceName
        self.audioURL = audioURL
        self.youtubeID = youtubeID
        self.imageURL = imageURL
    }
}
