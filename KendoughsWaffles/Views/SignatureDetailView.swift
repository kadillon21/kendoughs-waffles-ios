import SwiftUI

// Screen 11 — Signature waffle detail + add to order
struct SignatureDetailView: View {
    let waffle: SignatureWaffle
    @ObservedObject var order: Order
    var onDismiss: (() -> Void)? = nil
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Hero image area
                ZStack(alignment: .bottomLeading) {
                    waffle.color
                        .frame(height: 220)
                    VStack(alignment: .leading, spacing: 4) {
                        if waffle.tag == "TODAY ONLY" {
                            Text("DAILY SPECIAL")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.white.opacity(0.7))
                                .tracking(1)
                        }
                        Text(waffle.name)
                            .font(.system(size: 32, weight: .bold, design: .serif))
                            .foregroundColor(.white)
                    }
                    .padding(20)
                }
                
                VStack(alignment: .leading, spacing: 20) {
                    Text(waffle.details)
                        .font(.system(size: 16, design: .serif))
                        .padding(.horizontal)
                        .padding(.top)
                    
                    Text("WHAT'S IN IT")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    // Ingredients breakdown
                    VStack(spacing: 0) {
                        let parts = waffle.description.components(separatedBy: " · ")
                        detailRow("Waffle type", value: parts.first ?? "")
                        Divider().padding(.horizontal)
                        if parts.count > 1 {
                            detailRow("Toppings", value: parts[1])
                            Divider().padding(.horizontal)
                        }
                        if parts.count > 2 {
                            detailRow("Stuffed", value: parts[2])
                            Divider().padding(.horizontal)
                        }
                        detailRow("Size", value: "Regular")
                    }
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    HStack {
                        Circle()
                            .fill(Color.orange.opacity(0.3))
                            .frame(width: 8, height: 8)
                        Text("Made fresh, just for you")
                            .font(.system(size: 13))
                            .foregroundColor(.orange)
                    }
                    .padding(.horizontal)
                    
                    Button(action: {
                        let item = OrderItem(name: waffle.name, price: waffle.price, description: waffle.description)
                        order.items.append(item)
                        onDismiss?()
                    }) {
                        Text("Add to order · $\(waffle.price, specifier: "%.2f")")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(red: 0.15, green: 0.1, blue: 0.08))
                            .cornerRadius(14)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 40)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .ignoresSafeArea(edges: .top)
    }
    
    func detailRow(_ label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .frame(width: 100, alignment: .leading)
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .semibold))
                .multilineTextAlignment(.trailing)
        }
        .padding()
    }
}
