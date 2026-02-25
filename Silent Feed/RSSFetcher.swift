//
//  RSSFetcher.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import Foundation

class RSSFetcher {

    /// RSSをダウンロード
    func fetch(from urlString: String) async throws -> Data {

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        // ステータスチェック
        if let http = response as? HTTPURLResponse,
           !(200...299).contains(http.statusCode) {
            throw URLError(.badServerResponse)
        }

        return data
    }
}
