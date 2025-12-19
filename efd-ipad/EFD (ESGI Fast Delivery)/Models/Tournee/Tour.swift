//
//  Tour.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation

struct Tour: Decodable {
    let id: String
    let date: Date
    let status: String
    let courierId: String
}
