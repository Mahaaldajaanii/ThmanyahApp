
import Foundation

struct SearchResponse: Decodable {
    let sections: [SearchSection]
}

// MARK: - Section
struct SearchSection: Decodable {
    let name: String?
    let type: String?
    let contentType: String?
    let order: String?
    let content: [SearchItem]

    enum CodingKeys: String, CodingKey {
        case name
        case type
        case contentType = "content_type"
        case order
        case content
    }
}

// MARK: - Item
struct SearchItem: Decodable, Identifiable {

    let id: String
    let name: String
    let description: String?
    let avatarURL: String?

    enum CodingKeys: String, CodingKey {
        case podcastId = "podcast_id"
        case name
        case description
        case avatarURL = "avatar_url"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        id = (try? container.decode(String.self, forKey: .podcastId)) ?? UUID().uuidString
        name = (try? container.decode(String.self, forKey: .name)) ?? ""
        description = try? container.decode(String.self, forKey: .description)
        avatarURL = try? container.decode(String.self, forKey: .avatarURL)
    }
}

