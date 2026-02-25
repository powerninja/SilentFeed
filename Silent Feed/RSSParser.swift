//
//  RSSParser.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import Foundation

class RSSParser: NSObject, XMLParserDelegate {

    private var articles: [Article] = []

    private var currentElement = ""
    private var currentTitle = ""
    private var currentLink = ""
    private var currentDate = ""
    private var currentImageURL = ""
    private var currentDescription = ""

    // 外から呼ぶ関数
    func parse(data: Data) -> [Article] {
        articles = []

        let parser = XMLParser(data: data)
        parser.delegate = self
        parser.parse()
        print(String(data: data.prefix(2000), encoding: .utf8)!)

        return articles
    }

    // タグ開始
    func parser(
        _ parser: XMLParser,
        didStartElement elementName: String,
        namespaceURI: String?,
        qualifiedName qName: String?,
        attributes attributeDict: [String : String] = [:]
    ) {
        
        currentElement = elementName

        // media:content
        if elementName == "media:content",
           let url = attributeDict["url"] {
            currentImageURL = url
        }

        // media:thumbnail
        if elementName == "media:thumbnail",
           let url = attributeDict["url"] {
            currentImageURL = url
        }

        // enclosure
        if elementName == "enclosure",
           let type = attributeDict["type"],
           type.contains("image"),
           let url = attributeDict["url"] {
            currentImageURL = url
        }
    }

    // 中身の文字
    func parser(_ parser: XMLParser, foundCharacters string: String) {
        if currentElement == "description" {
            currentDescription += string
        }

        switch currentElement {
        case "title":
            currentTitle += string
        case "link":
            currentLink += string
        case "pubDate":
            currentDate += string
        default:
            break
        }
    }

    // タグ終了
    func parser(
        _ parser: XMLParser,
        didEndElement elementName: String,
        namespaceURI: String?,
        qualifiedName qName: String?
    ) {
        

        if elementName == "item" {
            let imageURL = extractImageURL(from: currentDescription)

            let article = Article(
                title: currentTitle.trimmingCharacters(in: .whitespacesAndNewlines),
                link: currentLink.trimmingCharacters(in: .whitespacesAndNewlines),
                pubDate: parseDate(currentDate),
                imageURL: imageURL ?? currentImageURL
            )

            articles.append(article)

            // リセット
            currentTitle = ""
            currentLink = ""
            currentDate = ""
            currentImageURL = ""
            currentDescription = ""
        }
    }

    // 日付変換
    private func parseDate(_ string: String) -> Date? {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "EEE, dd MMM yyyy HH:mm:ss Z"
        return formatter.date(from: string)
    }
    
    func extractImageURL(from html: String) -> String? {
        let pattern = #"img[^>]+src="([^">]+)"#
        if let regex = try? NSRegularExpression(pattern: pattern),
           let match = regex.firstMatch(
                in: html,
                range: NSRange(html.startIndex..., in: html)
           ),
           let range = Range(match.range(at: 1), in: html) {
            return String(html[range])
        }
        return nil
    }
}
