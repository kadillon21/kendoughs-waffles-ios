import SwiftUI

// Screen 04 — Current order hub
struct OrderView: View {
    @ObservedObject var order: Order
    @State private var showAddWaffle = false
    @State private var showAddDrink = false
    @State private var showAddSide = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                
                // Running total card
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(red: 0.15, green: 0.1, blue: 0.08))
                    VStack(alignment: .leading) {
                        Text("RUNNING TOTAL")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.orange)
                        Text("$\(order.total, specifier: "%.2f")")
                            .font(.system(size: 48, weight: .bold, design: .serif))
                            .foregroundColor(.white)
                        Text("\(order.itemCount) items in cart")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(height: 140)
                .padding(.horizontal)
                
                // Add to order buttons
                Text("ADD TO ORDER")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.secondary)
                    .tracking(1)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                
                HStack(spacing: 12) {
                    Button(action: { showAddWaffle = true }) {
                        OrderButtonView(icon: "🧇", label: "Waffle")
                    }
                    Button(action: { showAddDrink = true }) {
                        OrderButtonView(icon: "🥤", label: "Drink")
                    }
                    Button(action: { showAddSide = true }) {
                        OrderButtonView(icon: "🍟", label: "Side")
                    }
                }
                .padding(.horizontal)
                
                // Items list
                if !order.items.isEmpty {
                    Text("YOUR ITEMS")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.secondary)
                        .tracking(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    
                    ForEach(order.items) { item in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.name)
                                    .font(.system(size: 16, weight: .semibold))
                                Text(item.description)
                                    .font(.system(size: 13))
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text("$\(item.price, specifier: "%.2f")")
                                    .font(.system(size: 15, weight: .semibold))
                                Button("Remove") {
                                    order.items.removeAll { $0.id == item.id }
                                }
                                .font(.system(size: 12))
                                .foregroundColor(.red)
                            }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                }
                
                // Checkout + cancel
                if order.itemCount > 0 {
                    NavigationLink(destination: CheckoutView(order: order)) {
                        Text("Checkout · $\(order.total, specifier: "%.2f")")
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
                    .padding(.bottom)
                }
            }
            .padding(.top)
        }
        .navigationTitle("Current Order")
        .navigationBarTitleDisplayMode(.inline)
        // navigationDestination flips a bool to push/pop cleanly
        .navigationDestination(isPresented: $showAddWaffle) {
            AddWaffleView(order: order, onDismiss: { showAddWaffle = false })
        }
        .navigationDestination(isPresented: $showAddDrink) {
            AddDrinkView(order: order, onDismiss: { showAddDrink = false })
        }
        .navigationDestination(isPresented: $showAddSide) {
            AddSideView(order: order, onDismiss: { showAddSide = false })
        }
    }
}

// Reusable add button card
struct OrderButtonView: View {
    let icon: String
    let label: String
    
    var body: some View {
        VStack(spacing: 8) {
            Text(icon).font(.system(size: 28))
            Text(label)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }
}
