//
//  AnyCodableDouble.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

struct AnyCodableDouble: Codable {
    let value: Double?

    init(_ value: Double?) { self.value = value }

    init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()

        if c.decodeNil() {
            value = nil
            return
        }

        if let d = try? c.decode(Double.self) {
            value = d
            return
        }

        if let s = try? c.decode(String.self) {
            value = Double(s.replacingOccurrences(of: ",", with: "."))
            return
        }

        value = nil
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.singleValueContainer()
        if let v = value {
            try c.encode(v)
        } else {
            try c.encodeNil()
        }
    }
}
