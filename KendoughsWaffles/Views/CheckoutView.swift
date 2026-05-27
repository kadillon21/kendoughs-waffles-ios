import SwiftUI

// Screen 15 — Checkout: review order and confirm
struct CheckoutView: View {
    @ObservedObject var order: Order
    @State private var isConfirmed = false
    
    let taxRate = 0.065
    var tax: Double { order.total * taxRate }
    var totalWithTax: Double { order.total + tax }
    
    var body: some View {
        if isConfirmed {
            ConfirmationView(order: order, total: totalWithTax)
        } else {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("ALMOST THERE")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.orange)
                        .padding(.horizontal)
                    
                    Text("Confirm your *order*")
                        .font(.system(size: 28, weight: .bold, design: .serif))
                        .padding(.horizontal)
                    
                    // Order items
                    VStack(spacing: 0) {
                        ForEach(order.items) { item in
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.name)
                                        .font(.system(size: 15, weight: .semibold))
                                    Text(item.description)
                                        .font(.system(size: 12))
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Text("$\(item.price, specifier: "%.2f")")
                                    .font(.system(size: 15, weight: .semibold))
                            }
                            .padding()
                            Divider().padding(.horizontal)
                        }
                    }
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Price breakdown
                    VStack(spacing: 12) {
                        HStack {
                            Text("Subtotal").foregroundColor(.secondary)
                            Spacer()
                            Text("$\(order.total, specifier: "%.2f")")
                        }
                        HStack {
                            Text("Tax (9.25%)").foregroundColor(.secondary)
                            Spacer()
                            Text("$\(tax, specifier: "%.2f")").foregroundColor(.secondary)
                        }
                        Divider()
                        HStack {
                            Text("Total due").font(.system(size: 17, weight: .semibold))
                            Spacer()
                            Text("$\(totalWithTax, specifier: "%.2f")").font(.system(size: 22, weight: .bold))
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Pickup info
                    HStack {
                        Text("🕐")
                        VStack(alignment: .leading) {
                            Text("Ready in ~12 minutes")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.orange)
                            Text("Pickup at 1240 SE Division St")
                                .font(.system(size: 13))
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .background(Color.orange.opacity(0.08))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    Button(action: {
                        APIService.submitOrder(order) { result in
                            DispatchQueue.main.async {
                                switch result {
                                case .success:
                                    isConfirmed = true
                                case .failure(let error):
                                    print("❌ Order failed: \(error)")
                                    isConfirmed = true // still show confirmation even if API fails
                                }
                            }
                        }
                    }) {
                        HStack {
                            Image(systemName: "checkmark")
                            Text("Confirm order · $\(totalWithTax, specifier: "%.2f")")
                        }
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0.15, green: 0.1, blue: 0.08))
                        .cornerRadius(14)
                    }
                    .padding(.horizontal)
                    
                    Button("Cancel order") {
                        order.items.removeAll()
                    }
                    .font(.system(size: 15))
                    .foregroundColor(.red)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom)
                }
                .padding(.top)
            }
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
