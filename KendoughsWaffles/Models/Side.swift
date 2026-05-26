//
//  Side.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import Foundation

struct Side: Decodable, Identifiable {
    let id: Int
    let name: String
    let price: Double
    let stockCount: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case price
        case stockCount
    }
}
