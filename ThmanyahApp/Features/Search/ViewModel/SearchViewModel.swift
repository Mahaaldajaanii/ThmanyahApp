//
//  SearchViewModel.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import Foundation

@MainActor
final class SearchViewModel {

    private let service: SearchServiceProtocol

    init(service: SearchServiceProtocol) {
        self.service = service
    }

    func loadSections() async throws -> [SearchSection] {
        return try await service.fetchSections()
    }

    func filterSections(_ sections: [SearchSection], query: String) -> [SearchSection] {
        let text = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !text.isEmpty else { return sections }
        return sections.compactMap { section -> SearchSection? in
            let filteredContent = section.content.filter {
                $0.name.lowercased().contains(text)
            }
            guard !filteredContent.isEmpty else { return nil }

            return SearchSection(
                name: section.name,
                type: section.type,
                contentType: section.contentType,
                order: section.order,
                content: filteredContent
            )
        }
    }
}
