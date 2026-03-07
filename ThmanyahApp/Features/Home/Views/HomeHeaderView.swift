//
//  HomeHeaderView.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import SwiftUI

struct HomeHeaderView: View {
    let greeting: String
    let name: String
    let onLanguageToggle: () -> Void

    var body: some View {
        HStack(spacing: 12) {

            Button(action: onLanguageToggle) {
                HStack(spacing: 4) {
                    Image(systemName: "globe")
                        .imageScale(.large)
                    Text("AR/EN")
                        .font(AppFont.regular(12))
                }
                .foregroundStyle(.white)
            }

            Spacer()

            HStack(spacing: 10) {

                HStack(spacing: 6) {
                    Image(systemName: "sun.max.fill")
                        .foregroundStyle(.yellow)
                        .font(.system(size: 16, weight: .semibold))
                    Text("\(name)، \(greeting)")
                        .font(AppFont.semibold(20))
                        .foregroundStyle(.white)
                
                }
     

                Circle()
                    .fill(Color.green.opacity(0.9))
                    .frame(width: 30, height: 30)
                    .overlay(
                        Image(systemName: "person.fill")
                            .foregroundStyle(.white)
                            .font(AppFont.regular(12))
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 6)
    }
}
