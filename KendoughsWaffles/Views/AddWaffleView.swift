import SwiftUI

// Screen 05 — Choose waffle path (build, signature, daily special)
struct AddWaffleView: View {
    @ObservedObject var order: Order
    let onDismiss: () -> Void
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("How should we\n*build it?*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                Text("Pick a starting point — you can always customize.")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                // Build your own
                NavigationLink(destination: BuildTypeView(order: order, onDismiss: onDismiss)) {
                    MenuCard(label: "FROM SCRATCH", title: "Build Your Own",
                             subtitle: "Pick your type, size, toppings, and stuffing.", dark: false)
                }
                
                // Signature waffles
                NavigationLink(destination: SignatureListView(order: order, onDismiss: onDismiss)) {
                    MenuCard(label: "CURATED", title: "Signature Waffles",
                             subtitle: "Chef-built classics, ready to go.", dark: false)
                }
                
                // Daily special — adds directly
                Button(action: {
                    let item = OrderItem(
                        name: "The Red Royale",
                        price: 13.00,
                        description: "Red Velvet · Ice Cream, Fresh Blueberries, Cookie Butter · Stuffed: Cream Cheese"
                    )
                    order.items.append(item)
                    onDismiss()
                }) {
                    MenuCard(label: "TODAY ONLY", title: "Daily Special",
                             subtitle: "The Red Royale · $13.00", dark: true)
                }
            }
            .padding(.top)
        }
        .navigationTitle("Add a Waffle")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Reusable card for menu choices
struct MenuCard: View {
    let label: String
    let title: String
    let subtitle: String
    let dark: Bool
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(label)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(dark ? .white.opacity(0.7) : .orange)
                    .tracking(1)
                Text(title)
                    .font(.system(size: 22, weight: .bold, design: .serif))
                    .foregroundColor(dark ? .white : .primary)
                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(dark ? .white.opacity(0.8) : .secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(dark ? .white.opacity(0.6) : .secondary)
        }
        .padding(20)
        .background(dark ? Color(red: 0.55, green: 0.1, blue: 0.2) : Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 4)
        .padding(.horizontal)
    }
}
