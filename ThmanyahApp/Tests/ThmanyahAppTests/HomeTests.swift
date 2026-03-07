//
//  HomeTests.swift
//  ThmanyahAppTests
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import XCTest
@testable import ThmanyahApp

final class HomeTests: XCTestCase {

    @MainActor
    func test_loadHome_returnsSections() async throws {
        let service = MockHomeService()
        let viewModel = HomeViewModel(service: service)

        await viewModel.load()

        XCTAssertEqual(viewModel.sections.count, 4)
        XCTAssertEqual(viewModel.sections[0].name, "Top Podcasts")
        XCTAssertEqual(viewModel.sections[1].name, "Trending Episodes")
        XCTAssertEqual(viewModel.sections[2].name, "Bestselling Audiobooks")
        XCTAssertEqual(viewModel.sections[3].name, "Must-Read Audio Articles")
    }
}
