//
//  LanguageManager.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 23/11/2025.
//


import SwiftUI

class LanguageManager: ObservableObject {
    static let shared = LanguageManager()

    @AppStorage("appLanguage") var appLanguage: String = Locale.current.language.languageCode?.identifier ?? "fr" {
        didSet {
            print("🔄 Langue changée →", appLanguage)
            objectWillChange.send()
        }
    }

    func setLanguage(_ lang: String) {
        print("🌐 Demande de changement vers :", lang)
        appLanguage = lang
    }

    var locale: Locale {
        print("📣 Locale envoyée à SwiftUI →", appLanguage)
        return Locale(identifier: appLanguage)
    }
}
