//
//  String+Localized.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 23/11/2025.
//

import Foundation

extension String {
    var localized: String {
        NSLocalizedString(self, comment: "")
    }
}
