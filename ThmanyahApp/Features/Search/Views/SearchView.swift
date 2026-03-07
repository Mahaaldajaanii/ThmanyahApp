//
//  SearchView.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 05/03/2026.
//

import Foundation
import SwiftUI

struct SearchView: UIViewControllerRepresentable {

    let viewModel: SearchViewModel

    init(viewModel: SearchViewModel = DIContainer.shared.makeSearchViewModel()) {
        self.viewModel = viewModel
    }

    func makeUIViewController(context: Context) -> SearchViewController {
        let controller = SearchViewController(nibName: "SearchViewController", bundle: nil)
        controller.viewModel = viewModel
        return controller
    }

    func updateUIViewController(_ uiViewController: SearchViewController, context: Context) {}
}
