//
//  Topping.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import Foundation

// Matches the JSON return from /api/toppings
struct Topping: Decodable, Identifiable {
    let id: Int
    let label: String
    let price: Double
    let extraCost: Double
    
    var isPremium: Bool {
        extraCost > 0
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case label
        case price
        case extraCost
    }
}
