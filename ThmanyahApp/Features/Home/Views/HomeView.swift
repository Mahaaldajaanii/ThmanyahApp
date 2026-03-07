//
//  HomeView.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//


import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel
    @State private var selectedTab: HomeTab = .forYou
    @State private var showLanguageRestartAlert = false

    init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    private var filteredSections: [HomeSection] {
        guard let type = selectedTab.contentType else { return viewModel.sections }
        return viewModel.sections.filter { section in
            
            section.contentType.debugValue == type.debugValue
        }
    }

    var body: some View {
        ZStack(alignment: .top) {

            Color.black.ignoresSafeArea()

            content
                .padding(.top, 110)

            VStack(spacing: 0) {
                HomeHeaderView(
                    greeting: "home_greeting_evening".localized,
                    name: "home_greeting_name".localized,
                    onLanguageToggle: toggleLanguage
                )
                HomeTabsView(selected: $selectedTab)
            }
            .font(AppFont.regular(14))
            .background(
                LinearGradient(
                    colors: [Color.black, Color.black.opacity(0.95), Color.black.opacity(0.0)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
        .task { await viewModel.load() }
        .alert("language_change_title".localized, isPresented: $showLanguageRestartAlert) {
            Button("ok".localized, role: .cancel) { }
        } message: {
            Text("language_change_restart_message".localized)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
                .tint(.white)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

        case .failed(let msg):
            VStack(spacing: 12) {
                Text("home_error_title".localized).foregroundStyle(.white)
                Text(msg).font(.footnote).foregroundStyle(.white.opacity(0.7))
                Button("home_retry".localized) { Task { await viewModel.load() } }
                    .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

        case .loaded:
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 18) {
                    ForEach(filteredSections, id: \.id) { section in
                        SectionView(section: section)
                    }
                }
                .padding(.vertical, 12)
            }
        }
    }
    
    private func toggleLanguage() {
        let currentLanguage = Locale.preferredLanguages.first?.lowercased() ?? "en"
        let nextLanguage = currentLanguage.hasPrefix("ar") ? "en" : "ar"

        UserDefaults.standard.set([nextLanguage], forKey: "AppleLanguages")
        UserDefaults.standard.synchronize()

        showLanguageRestartAlert = true
    }
}
