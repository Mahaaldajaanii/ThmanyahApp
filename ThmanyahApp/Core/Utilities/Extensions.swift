//
//  Extensions.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import Foundation
import SwiftUI
import UIKit
import UIKit

enum AppFont {

    // MARK: - SwiftUI Fonts

    static func regular(_ size: CGFloat) -> Font {
        .custom("IBMPlexSansArabic-Regular", size: size)
    }

    static func medium(_ size: CGFloat) -> Font {
        .custom("IBMPlexSansArabic-Medium", size: size)
    }

    static func semibold(_ size: CGFloat) -> Font {
        .custom("IBMPlexSansArabic-SemiBold", size: size)
    }

    static func bold(_ size: CGFloat) -> Font {
        .custom("IBMPlexSansArabic-Bold", size: size)
    }

    // MARK: - UIKit Fonts

    static func uiRegular(_ size: CGFloat) -> UIFont {
        UIFont(name: "IBMPlexSansArabic-Regular", size: size) ?? .systemFont(ofSize: size)
    }

    static func uiMedium(_ size: CGFloat) -> UIFont {
        UIFont(name: "IBMPlexSansArabic-Medium", size: size) ?? .systemFont(ofSize: size)
    }

    static func uiSemibold(_ size: CGFloat) -> UIFont {
        UIFont(name: "IBMPlexSansArabic-SemiBold", size: size) ?? .systemFont(ofSize: size)
    }

    static func uiBold(_ size: CGFloat) -> UIFont {
        UIFont(name: "IBMPlexSansArabic-Bold", size: size) ?? .boldSystemFont(ofSize: size)
    }
}

// MARK: - Localization

public extension String {
    var localized: String {
        NSLocalizedString(self, comment: "")
    }
}
