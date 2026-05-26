//
//  Order.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import Foundation
import Combine

// Tracks everything that is inside current customers order
class Order: ObservableObject {
    @Published var items: [OrderItem] = []
    
    var total: Double {
        items.reduce(0) { $0 + $1.price }
    }
    
    var itemCount: Int {
        items.count
    }
    
}

struct OrderItem: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let description: String
}
