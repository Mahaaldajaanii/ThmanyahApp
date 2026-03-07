//
//  ThmanyahAppApp.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import SwiftUI
import UIKit

@main
struct ThmanyahAppApp: App {

    private let apiClient = APIClient()

    init() {
        UIView.appearance().semanticContentAttribute = .unspecified
    }

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(\.font, AppFont.regular(14))
        }
    }
}
