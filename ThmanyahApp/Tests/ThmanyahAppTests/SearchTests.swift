//
//  SearchTests.swift
//  ThmanyahAppTests
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import Foundation
import XCTest
@testable import ThmanyahApp

final class SearchTests: XCTestCase {

    @MainActor
    func test_filterSections_filtersItemsByNameAcrossSections() async throws {
        let service = MockSearchService()
        let viewModel = SearchViewModel(service: service)

        let sections = try await service.fetchSections()
        let result = viewModel.filterSections(sections, query: "Awesome")

        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.name, "c")
        XCTAssertEqual(result.first?.content.count, 1)
        XCTAssertEqual(result.first?.content.first?.name, "Awesome Steel Keyboard")
    }
    
    @MainActor
    func test_filterSections_returnsEmptyWhenNoMatch() async throws {
        let service = MockSearchService()
        let viewModel = SearchViewModel(service: service)

        let sections = try await service.fetchSections()
        let result = viewModel.filterSections(sections, query: "NotExisting")

        XCTAssertTrue(result.isEmpty)
    }
}


