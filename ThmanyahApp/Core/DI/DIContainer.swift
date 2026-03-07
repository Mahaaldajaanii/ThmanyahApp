//
//  DIContainer.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 07/03/2026.
//

import Foundation

final class DIContainer {

    static let shared = DIContainer()

    private init() {}

    // MARK: - Services

    lazy var apiClient = APIClient()

    lazy var homeService: HomeServiceProtocol = {
        HomeService(api: apiClient)
    }()

    lazy var searchService: SearchServiceProtocol = {
        SearchService(api: apiClient)
    }()

    // MARK: - ViewModels

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(service: homeService)
    }

    func makeSearchViewModel() -> SearchViewModel {
        SearchViewModel(service: searchService )
    }
}
