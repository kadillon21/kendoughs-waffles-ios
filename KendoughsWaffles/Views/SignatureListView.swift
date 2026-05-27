import SwiftUI

// Signature waffle data model (hardcoded — not from API)
struct SignatureWaffle: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let description: String
    let details: String
    let tag: String
    let color: Color
}

// Screen 10 — Signature waffles list
struct SignatureListView: View {
    @ObservedObject var order: Order
    var onDismiss: (() -> Void)? = nil
    
    let signatures: [SignatureWaffle] = [
        SignatureWaffle(
            name: "The Classic Ken", price: 8.00,
            description: "Buttermilk · Butter, Maple Syrup",
            details: "A golden buttermilk waffle kept simple and perfect — finished with creamy butter and a generous pour of maple syrup. The one that started it all.",
            tag: "ORIGINAL", color: Color(red: 0.75, green: 0.55, blue: 0.1)
        ),
        SignatureWaffle(
            name: "The Nutella Dream", price: 12.00,
            description: "Belgian · Nutella, Fresh Strawberries, Whipped Cream · Stuffed: Nutella",
            details: "A Belgian waffle stuffed with rich Nutella, topped with fresh strawberries and whipped cream. Warning: this one is dangerously good.",
            tag: "FAN FAVORITE", color: Color(red: 0.35, green: 0.15, blue: 0.05)
        ),
        SignatureWaffle(
            name: "The Sunrise", price: 11.00,
            description: "Churro · Bacon Crumbles, Maple Syrup, Powdered Sugar",
            details: "A cinnamon-sugar churro waffle topped with crispy bacon crumbles, maple syrup, and powdered sugar. Sweet meets savory.",
            tag: "SWEET + SALTY", color: Color(red: 0.65, green: 0.35, blue: 0.1)
        ),
        SignatureWaffle(
            name: "The Red Royale", price: 13.00,
            description: "Red Velvet · Ice Cream, Fresh Blueberries, Cookie Butter · Stuffed: Cream Cheese",
            details: "A bold red velvet waffle stuffed with cream cheese, crowned with a scoop of ice cream, fresh blueberries, and cookie butter. Dessert for breakfast — no apologies.",
            tag: "TODAY ONLY", color: Color(red: 0.55, green: 0.1, blue: 0.2)
        )
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                Text("Chef-built *favorites*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                Text("Tested, tasted, and ready to order.")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                ForEach(signatures) { waffle in
                    NavigationLink(destination: SignatureDetailView(waffle: waffle, order: order, onDismiss: onDismiss)) {
                        SignatureCard(waffle: waffle)
                    }
                }
            }
            .padding(.top)
            .padding(.bottom, 40)
        }
        .navigationTitle("Signature Waffles")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Card shown in the signature list
struct SignatureCard: View {
    let waffle: SignatureWaffle
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topLeading) {
                waffle.color
                    .frame(height: 80)
                Text(waffle.tag)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.white.opacity(0.9))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.black.opacity(0.2))
                    .cornerRadius(6)
                    .padding(12)
            }
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(waffle.name)
                        .font(.system(size: 20, weight: .bold, design: .serif))
                        .foregroundColor(.primary)
                    Spacer()
                    Text("$\(waffle.price, specifier: "%.2f")")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)
                }
                Text(waffle.description)
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                Text(waffle.details)
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .padding(.top, 2)
            }
            .padding(16)
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.06), radius: 6)
        .padding(.horizontal)
        .padding(.vertical, 4)
    }
}
