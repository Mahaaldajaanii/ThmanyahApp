//
//  HomeTab.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import Foundation
import SwiftUI

enum HomeTab: CaseIterable, Identifiable {
    case podcast
    case audioArticles
    case books
    case episodes
    case forYou

    var id: String { title }

    var title: String {
        switch self {
        case .podcast:
            return "home_tab_podcast".localized
        case .audioArticles:
            return "home_tab_audio_articles".localized
        case .books:
            return "home_tab_books".localized
        case .episodes:
            return "home_tab_episodes".localized
        case .forYou:
            return "home_tab_for_you".localized
        }
    }

    var contentType: ContentType? {
        switch self {
        case .podcast: return .podcast
        case .episodes: return .episode
        case .books: return .audiobook
        case .audioArticles: return .audioArticle
        case .forYou: return nil
        }
    }
}

struct HomeTabsView: View {
    @Binding var selected: HomeTab

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(HomeTab.allCases) { tab in
                    Button {
                        selected = tab
                    } label: {
                        Text(tab.title)
                            .font(AppFont.semibold(12))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 9)
                            .background(
                                Capsule()
                                    .fill(selected == tab ? Color.red : Color.white.opacity(0.08))
                            )
                            .foregroundStyle(.white)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 10)
        }
    }
}
