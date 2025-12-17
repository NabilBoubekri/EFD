//
//  FooterLanguageSwitcher.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 23/11/2025.
//


import SwiftUI

struct FooterLanguageSwitcher: View {
    @ObservedObject var lang = LanguageManager.shared

    var body: some View {
        HStack(spacing: 20) {
            Button(action: {
                print("🇫🇷 Bouton FR appuyé")
                lang.setLanguage("fr")
            }) {
                Text("🇫🇷")
                    .font(.largeTitle)
                    .opacity(lang.appLanguage == "fr" ? 1 : 0.4)
            }

            Button(action: {
                print("🇬🇧 Bouton EN appuyé")
                lang.setLanguage("en")
            }) {
                Text("🇬🇧")
                    .font(.largeTitle)
                    .opacity(lang.appLanguage == "en" ? 1 : 0.4)
            }

            Button(action: {
                print("🇪🇸 Bouton ES appuyé")
                lang.setLanguage("es")
            }) {
                Text("🇪🇸")
                    .font(.largeTitle)
                    .opacity(lang.appLanguage == "es" ? 1 : 0.4)
            }
        }
        .padding(.vertical, 10)
    }
}

#Preview {
    FooterLanguageSwitcher()
}