//
//  Drink.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import Foundation

// Matches the JSON return from /api/drinks
struct Drink: Decodable, Identifiable {
    let id: Int
    let name: String
    let price: Double
    let stockCount: Int
    
    // Maps JSON field maps to correct properities
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case price
        case stockCount
    }
}
