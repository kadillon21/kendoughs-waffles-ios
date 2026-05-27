import Foundation
import Combine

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
