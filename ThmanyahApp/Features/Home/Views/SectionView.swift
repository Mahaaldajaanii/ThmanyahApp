//
//  SectionView.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import SwiftUI

struct SectionView: View {

    let section: HomeSection

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {

            HStack {
                Text(section.name)
                    .font(AppFont.semibold(20))
                    .foregroundStyle(section.type == .bigSquare ? .yellow : .white)

                Spacer()

                Image(systemName: "chevron.forward")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.55))
                    .padding(6)
                    .background(Circle().fill(Color.white.opacity(0.06)))
            }
            .padding(.horizontal, 16)

            switch section.type {
            case .square:
                SquareSectionView(items: section.content)

            case .bigSquare:
                BigSquareSectionView(items: section.content)

            case .twoLinesGrid:
                GridSectionView(items: section.content)

            case .unknown:
                EmptyView()
            }
        }
    }
}

// MARK: - Section Layout Views

struct SquareSectionView: View {
    let items: [ContentItem]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 12) {
                ForEach(items.indices, id: \.self) { idx in
                    ContentCardView(item: items[idx], size: CGSize(width: 150, height: 210))
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

struct BigSquareSectionView: View {
    let items: [ContentItem]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 12) {
                ForEach(items.indices, id: \.self) { idx in
                    ContentCardView(item: items[idx], size: CGSize(width: 260, height: 320))
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

struct GridSectionView: View {
    let items: [ContentItem]

    private let cardSize = CGSize(width: 200, height: 140)
    private let textAreaHeight: CGFloat = 84

    private var cardTotalHeight: CGFloat {
        cardSize.height + textAreaHeight
    }

    private var rows: [GridItem] {
        [
            GridItem(.fixed(cardTotalHeight), spacing: 12),
            GridItem(.fixed(cardTotalHeight), spacing: 12)
        ]
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHGrid(rows: rows, spacing: 12) {
                ForEach(items.indices, id: \.self) { idx in
                    ContentCardView(item: items[idx], size: cardSize)
                }
            }
            .frame(height: cardTotalHeight * 2 + 12)
            .padding(.horizontal, 16)
        }
    }
}

// MARK: - Shared Card

private struct ContentCardView: View {
    let item: ContentItem
    let size: CGSize

    private let textAreaHeight: CGFloat = 84

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.06))

                if let url = item.avatarUrl {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView().tint(.white)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: size.width, height: size.height)
                                .clipped()
                        case .failure:
                            Image(systemName: "photo")
                                .imageScale(.large)
                                .foregroundStyle(.white.opacity(0.6))
                        @unknown default:
                            EmptyView()
                        }
                    }
                    .frame(width: size.width, height: size.height)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                } else {
                    Image(systemName: "waveform")
                        .imageScale(.large)
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
            .frame(width: size.width, height: size.height)
            .clipped()

            VStack(alignment: .leading, spacing: 6) {
                Text(item.name.cleanHTML)
                    .font(AppFont.semibold(14))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                if let desc = item.description?.cleanHTML, !desc.isEmpty {
                    Text(desc)
                        .font(AppFont.regular(12))
                        .foregroundStyle(.white.opacity(0.65))
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                } else {
                    Text(" ")
                        .font(AppFont.regular(12))
                        .foregroundStyle(.white.opacity(0.65))
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                        .hidden()
                }
            }
            .padding(12)
            .frame(width: size.width, height: textAreaHeight, alignment: .topLeading)
        }
        .frame(width: size.width, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white.opacity(0.04))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.white.opacity(0.06), lineWidth: 1)
        )
    }
}
extension String {
    var cleanHTML: String {
        replacingOccurrences(of: "<br>", with: " ")
            .replacingOccurrences(of: "<br/>", with: " ")
            .replacingOccurrences(of: "\n", with: " ")
            .replacingOccurrences(of: "\t", with: " ")
    }
}
