//
//  HomeSection.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import Foundation

struct HomeResponse: Decodable {
    let sections: [HomeSection]
}

struct HomeSection: Identifiable, Decodable {
    let id: UUID = UUID()
    let name: String
    let type: SectionLayoutType
    let contentType: ContentType
    let order: Int
    let content: [ContentItem]

    enum CodingKeys: String, CodingKey {
        case name, type, order, content
        case contentType = "content_type"
    }
}

enum SectionLayoutType: Decodable, Equatable {
    case square
    case twoLinesGrid
    case bigSquare
    case unknown(String)

    private static func map(_ rawValue: String) -> SectionLayoutType {
        switch rawValue {
        case "square":
            return .square
        case "2_lines_grid":
            return .twoLinesGrid
        case "big square", "big_square":
            return .bigSquare
        default:
            return .unknown(rawValue)
        }
    }

    init(from decoder: Decoder) throws {
        let rawValue = try decoder.singleValueContainer().decode(String.self)
        self = Self.map(rawValue)
    }

    var debugValue: String {
        switch self {
        case .square: return "square"
        case .twoLinesGrid: return "2_lines_grid"
        case .bigSquare: return "big square"
        case .unknown(let v): return v
        }
    }
}

enum ContentType: Decodable, Equatable {
    case podcast
    case episode
    case audiobook
    case audioArticle
    case unknown(String)

    private static func map(_ rawValue: String) -> ContentType {
        switch rawValue {
        case "podcast":
            return .podcast
        case "episode":
            return .episode
        case "audiobook":
            return .audiobook
        case "audio_article":
            return .audioArticle
        default:
            return .unknown(rawValue)
        }
    }

    init(from decoder: Decoder) throws {
        let rawValue = try decoder.singleValueContainer().decode(String.self)
        self = Self.map(rawValue)
    }

    var debugValue: String {
        switch self {
        case .podcast: return "podcast"
        case .episode: return "episode"
        case .audiobook: return "audiobook"
        case .audioArticle: return "audio_article"
        case .unknown(let v): return v
        }
    }
}

struct ContentItem: Decodable, Identifiable {

    let id: String
    let name: String
    let description: String?
    let avatarUrl: URL?

    private static func decodeFirstString(
        from container: KeyedDecodingContainer<CodingKeys>,
        keys: [CodingKeys]
    ) -> String? {
        for key in keys {
            if let value = try? container.decode(String.self, forKey: key) {
                return value
            }
        }
        return nil
    }

    private static func decodeFirstURL(
        from container: KeyedDecodingContainer<CodingKeys>,
        keys: [CodingKeys]
    ) -> URL? {
        for key in keys {
            if let value = try? container.decode(URL.self, forKey: key) {
                return value
            }
        }
        return nil
    }

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case title
        case description
        case avatarUrl = "avatar_url"
        case image

        case podcastId = "podcast_id"
        case episodeId = "episode_id"
        case audiobookId = "audiobook_id"
        case articleId = "article_id"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        id = Self.decodeFirstString(
            from: container,
            keys: [.id, .podcastId, .episodeId, .audiobookId, .articleId]
        ) ?? UUID().uuidString

        name = Self.decodeFirstString(
            from: container,
            keys: [.name, .title]
        ) ?? "—"

        description = try? container.decode(String.self, forKey: .description)

        avatarUrl = Self.decodeFirstURL(
            from: container,
            keys: [.avatarUrl, .image]
        )
    }
}
