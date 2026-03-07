//
//  HomeService.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import Foundation

protocol HomeServiceProtocol {
    func fetchHome() async throws -> [HomeSection]
}

final class HomeService: HomeServiceProtocol {

    private let api: APIClientProtocol
    private let url = URL(string: "https://api-v2-b2sit6oh3a-uc.a.run.app/home_sections")!

    init(api: APIClientProtocol) {
        self.api = api
    }

    func fetchHome() async throws -> [HomeSection] {
        let res: HomeResponse = try await api.get(url)
        return res.sections.sorted { $0.order < $1.order }
    }
}
// MARK: - Mock Service

struct MockHomeService: HomeServiceProtocol {

    func fetchHome() async throws -> [HomeSection] {
        let data = Data(mockJSON.utf8)
        let response = try JSONDecoder().decode(HomeResponse.self, from: data)
        return response.sections
    }

 var mockJSON: String {
        """
        {
          "sections": [
            {
              "name": "Top Podcasts",
              "type": "square",
              "content_type": "podcast",
              "order": 1,
              "content": [
                {
                  "podcast_id": "33223131",
                  "name": "NPR News Now",
                  "description": "The latest news in five minutes. Updated hourly.",
                  "avatar_url": "https://media.npr.org/assets/img/2023/03/01/npr-news-now_square.png?s=1400&c=66",
                  "episode_count": 2,
                  "duration": 600,
                  "priority": 1,
                  "popularityScore": 11,
                  "score": 240.0845
                }
              ]
            },
            {
              "name": "Trending Episodes",
              "type": "2_lines_grid",
              "content_type": "episode",
              "order": 2,
              "content": [
                {
                  "episode_id": "e35071e5-c224-58b8-9a33-93ab500c4832",
                  "name": "NPR News: 07-23-2024 4AM EDT",
                  "podcast_name": "NPR News Now",
                  "description": "NPR News: 07-23-2024 4AM EDT",
                  "avatar_url": "https://media.npr.org/assets/img/2023/03/01/npr-news-now_square.png?s=1400&c=66",
                  "duration": 300,
                  "audio_url": "https://example.com/audio.mp3",
                  "release_date": "2024-07-23T08:00:00.000Z",
                  "podcast_id": "121493675",
                  "score": 214.18567
                }
              ]
            },
            {
              "name": "Bestselling Audiobooks",
              "type": "big_square",
              "content_type": "audio_book",
              "order": 3,
              "content": [
                {
                  "audiobook_id": "audiobook_001",
                  "name": "The Art of War",
                  "author_name": "Sun Tzu",
                  "description": "An ancient military text on strategy and tactics.",
                  "avatar_url": "https://i.scdn.co/image/ab67616d00001e02ff9ca10b55ce82ae553c8228",
                  "duration": 36000,
                  "language": "en",
                  "release_date": "2023-01-10T08:00:00Z",
                  "score": 500
                }
              ]
            },
            {
              "name": "Must-Read Audio Articles",
              "type": "square",
              "content_type": "audio_article",
              "order": 4,
              "content": []
            }
          ]
        }
        """
    }
}
