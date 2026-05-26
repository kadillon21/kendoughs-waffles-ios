//
//  WaffleType.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import Foundation

// Matches the JSON returned from /api/waffletype
struct WaffleType: Decodable, Identifiable {
    let id: Int
    let waffleType: String
    let stockCount: Int
    let available: Bool
    
    enum CodingKeys: String, CodingKey {
        case id
        case waffleType
        case stockCount
        case available
    }
}

