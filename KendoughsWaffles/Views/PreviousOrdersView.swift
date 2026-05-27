import SwiftUI

// Past order data model
struct PastOrder: Identifiable {
    let id = UUID()
    let date: String
    let orderNumber: String
    let total: Double
    let items: [String]
}

// Screen 17 — Previous orders history
struct PreviousOrdersView: View {
    @State private var expandedId: UUID? = nil
    
    let pastOrders: [PastOrder] = [
        PastOrder(date: "May 18 · 9:34 AM", orderNumber: "#20260518-093412", total: 18.50,
                  items: ["The Nutella Dream — $12.00", "Coffee (Medium) — $2.50", "Bacon — $2.00", "Hash Browns — $1.50"]),
        PastOrder(date: "May 11 · 8:20 AM", orderNumber: "#20260511-082017", total: 14.00,
                  items: ["The Classic Ken — $8.00", "Orange Juice (Large) — $3.00", "Waffle Fries — $1.50"]),
        PastOrder(date: "May 3 · 10:12 AM", orderNumber: "#20260503-101245", total: 8.00,
                  items: ["The Classic Ken — $8.00"]),
        PastOrder(date: "Apr 28 · 7:45 AM", orderNumber: "#20260428-074533", total: 15.50,
                  items: ["The Sunrise — $11.00", "Coffee (Small) — $2.00", "Hash Browns — $1.50"])
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                Text("Your *receipts*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                Text("Tap to expand any order")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                ForEach(pastOrders) { pastOrder in
                    VStack(spacing: 0) {
                        // Header row — always visible
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(pastOrder.date)
                                    .font(.system(size: 15, weight: .semibold))
                                Text(pastOrder.orderNumber)
                                    .font(.system(size: 12))
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Text("$\(pastOrder.total, specifier: "%.2f")")
                                .font(.system(size: 16, weight: .bold))
                        }
                        .padding()
                        .onTapGesture {
                            withAnimation {
                                expandedId = expandedId == pastOrder.id ? nil : pastOrder.id
                            }
                        }
                        
                        // Expanded items
                        if expandedId == pastOrder.id {
                            Divider().padding(.horizontal)
                            ForEach(pastOrder.items, id: \.self) { item in
                                HStack {
                                    Circle()
                                        .stroke(Color.secondary, lineWidth: 1)
                                        .frame(width: 8, height: 8)
                                    Text(item)
                                        .font(.system(size: 13))
                                        .foregroundColor(.secondary)
                                    Spacer()
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 8)
                            }
                        }
                    }
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .padding(.horizontal)
                }
            }
            .padding(.top)
            .padding(.bottom, 40)
        }
        .navigationTitle("Previous Orders")
        .navigationBarTitleDisplayMode(.inline)
    }
}
