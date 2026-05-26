//
//  WaffleSize.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import Foundation

// Matches the JSON return from /api/toppings
struct WaffleSize: Decodable, Identifiable {
    let id: Int
    let waffleSize: String
    let stockCount: Int
    let available: Bool
    
    enum CodingKeys: String, CodingKey {
        case id
        case waffleSize
        case stockCount
        case available
    }
}
