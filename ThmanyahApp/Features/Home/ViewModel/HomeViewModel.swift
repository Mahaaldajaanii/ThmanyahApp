//
//  HomeViewModel.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {

    enum State: Equatable {
        case idle
        case loading
        case loaded
        case failed(String)
    }

    @Published private(set) var state: State = .idle
    @Published private(set) var sections: [HomeSection] = []

    private let service: HomeServiceProtocol

    init(service: HomeServiceProtocol) {
        self.service = service
    }

    func load() async {
        state = .loading
        do {
            sections = try await service.fetchHome()
            state = .loaded
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
