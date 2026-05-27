import SwiftUI

// Screen 02/03 — Home screen, adapts based on order state
struct HomeView: View {
    @ObservedObject var order: Order
    
    var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        if hour < 12 { return "Good morning, friend" }
        else if hour < 17 { return "Good afternoon, friend" }
        else { return "Good evening, friend" }
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Header
                HStack {
                    Text("Ken-dough's")
                        .font(.system(size: 18, weight: .semibold))
                    Spacer()
                    Text("● OPEN · 7AM–2PM")
                        .font(.system(size: 13))
                        .foregroundColor(.green)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(20)
                }
                .padding(.horizontal)
                .padding(.top)
                
                // Greeting
                VStack(alignment: .leading, spacing: 4) {
                    Text(greeting)
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)
                    Text("What are we\ncraving today?")
                        .font(.system(size: 34, weight: .bold, design: .serif))
                }
                .padding(.horizontal)
                
                // Daily special card
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(red: 0.55, green: 0.1, blue: 0.2))
                    VStack(alignment: .leading, spacing: 8) {
                        Text("DAILY SPECIAL · TODAY ONLY")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white.opacity(0.7))
                            .tracking(1)
                        Text("The Red Royale")
                            .font(.system(size: 28, weight: .bold, design: .serif))
                            .foregroundColor(.white)
                        Text("Red velvet, stuffed with cream cheese, crowned with ice cream.")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.8))
                        HStack {
                            Text("$13.00")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                            Text("· Order now →")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.7))
                        }
                    }
                    .padding(20)
                }
                .frame(height: 160)
                .padding(.horizontal)
                
                // New order / resume order button
                NavigationLink(destination: OrderView(order: order)) {
                    HStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.brown.opacity(0.3))
                            .frame(width: 44, height: 44)
                            .overlay(Text("🧇").font(.system(size: 22)))
                        VStack(alignment: .leading) {
                            Text(order.itemCount > 0 ? "IN PROGRESS" : "START HERE")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.orange)
                                .tracking(1)
                            Text(order.itemCount > 0 ? "Resume order" : "New order")
                                .font(.system(size: 22, weight: .bold, design: .serif))
                                .foregroundColor(.white)
                            if order.itemCount > 0 {
                                Text("\(order.itemCount) items · $\(order.total, specifier: "%.2f")")
                                    .font(.system(size: 13))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.white.opacity(0.6))
                    }
                    .padding(16)
                    .background(Color(red: 0.15, green: 0.1, blue: 0.08))
                    .cornerRadius(16)
                    .padding(.horizontal)
                }
                
                // Grid cards
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    NavigationLink(destination: SignatureListView(order: order)) {
                        HomeCardView(label: "BROWSE", title: "Signature Waffles", subtitle: "Our chef's classics", icon: "🧇")
                    }
                    NavigationLink(destination: MenuItemsView()) {
                        HomeCardView(label: "REFERENCE", title: "Menu Items", subtitle: "Everything we serve", icon: "📋")
                    }
                    NavigationLink(destination: PreviousOrdersView()) {
                        HomeCardView(label: "HISTORY", title: "Past Orders", subtitle: "Your receipts", icon: "🕐")
                    }
                    NavigationLink(destination: AboutView()) {
                        HomeCardView(label: "INFO", title: "About Us", subtitle: "Our story", icon: "ℹ️")
                    }
                }
                .padding(.horizontal)
            }
        }
        .navigationBarHidden(true)
    }
}

// Reusable card for the home grid
struct HomeCardView: View {
    let label: String
    let title: String
    let subtitle: String
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(icon)
                .font(.system(size: 28))
                .padding(.bottom, 8)
            Text(label)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.orange)
                .tracking(1)
            Text(title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.primary)
            Text(subtitle)
                .font(.system(size: 13))
                .foregroundColor(.secondary)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 4)
    }
}
