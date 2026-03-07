//
//  RootTabView.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 05/03/2026.
//

import SwiftUI
import UIKit

struct RootTabView: View {

    var body: some View {
        TabView {
            HomeView(
                viewModel: DIContainer.shared.makeHomeViewModel()
            )
            .tabItem {
                Image(systemName: "house.fill")
                Text("tab_home".localized)
            }

            SearchView(
                      viewModel: DIContainer.shared.makeSearchViewModel()
                  )
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("tab_search".localized)
                }
        }
        .tint(.white)
        .preferredColorScheme(.dark)
        .toolbarColorScheme(.dark, for: .tabBar)
        .toolbar(.visible, for: .tabBar)
        .toolbarBackground(Color.black, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
    }
}
