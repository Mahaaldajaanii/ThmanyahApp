//
//  SearchService.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//


import Foundation

protocol SearchServiceProtocol {
    func fetchSections() async throws -> [SearchSection]
}

final class SearchService: SearchServiceProtocol {

    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func fetchSections() async throws -> [SearchSection] {

        let endpoint = "https://mock.apidog.com/m1/735111-711675-default/search"

        let response: SearchResponse = try await api.request(url: endpoint)

        return response.sections
    }
}
 struct MockSearchService: SearchServiceProtocol {
    func fetchSections() async throws -> [SearchSection] {
        let data = Data(mockResponse.utf8)
        let response = try JSONDecoder().decode(SearchResponse.self, from: data)
        return response.sections
    }

 var mockResponse: String {
        """
        {
          "sections": [
            {
              "name": "c",
              "type": "veniam et officia elit",
              "content_type": "consectetur est cillum",
              "order": "irure officia",
              "content": [
                {
                  "podcast_id": "9d11fc22-f1e1-453d-b602-d3d47276b64c",
                  "name": "Awesome Steel Keyboard",
                  "description": "Boston's most advanced compression wear technology increases muscle oxygenation, stabilizes active muscles",
                  "avatar_url": "https://avatars.githubusercontent.com/u/79845527",
                  "episode_count": "80",
                  "duration": "11239",
                  "language": "est sed ex",
                  "priority": "Excepteur",
                  "popularityScore": "non do",
                  "score": "laboris culpa nulla esse"
                }
              ]
            }
          ]
        }
        """
    }
}
