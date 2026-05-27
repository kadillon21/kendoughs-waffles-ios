import SwiftUI

// Screen 08 — Build step 3: choose toppings (multi-select)
struct BuildToppingsView: View {
    @ObservedObject var order: Order
    let waffleType: WaffleType?
    let waffleSize: WaffleSize?
    let onDismiss: () -> Void
    @State private var toppings: [Topping] = []
    @State private var selected: [Topping] = []
    
    var runningTotal: Double {
        basePrice(waffleSize?.waffleSize ?? "") + selected.reduce(0) { $0 + $1.extraCost }
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                progressBar(step: 2)
                
                HStack {
                    stepLabel(step: 3)
                    Spacer()
                    Text("Running: $\(runningTotal, specifier: "%.2f")")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                Text("Pile on the *toppings*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                Text("Pick as many as you like.")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                // Free toppings section
                toppingSectionHeader("REGULAR · FREE", count: selected.filter { !$0.isPremium }.count)
                ForEach(toppings.filter { !$0.isPremium }) { topping in
                    ToppingRow(topping: topping, isSelected: selected.contains { $0.id == topping.id })
                        .onTapGesture { toggleTopping(topping) }
                }
                
                // Premium toppings section
                toppingSectionHeader("PREMIUM · +$1 EACH", count: selected.filter { $0.isPremium }.count)
                ForEach(toppings.filter { $0.isPremium }) { topping in
                    ToppingRow(topping: topping, isSelected: selected.contains { $0.id == topping.id })
                        .onTapGesture { toggleTopping(topping) }
                }
                
                NavigationLink(destination: BuildStuffedView(order: order, waffleType: waffleType, waffleSize: waffleSize, toppings: selected, onDismiss: onDismiss)) {
                    ContinueButton(enabled: true)
                }
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Build Your Own")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            APIService.fetchToppings { result in
                DispatchQueue.main.async {
                    if case .success(let t) = result { toppings = t }
                }
            }
        }
    }
    
    func toggleTopping(_ topping: Topping) {
        if selected.contains(where: { $0.id == topping.id }) {
            selected.removeAll { $0.id == topping.id }
        } else {
            selected.append(topping)
        }
    }
    
    func toppingSectionHeader(_ title: String, count: Int) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.secondary)
            Spacer()
            if count > 0 {
                Text("\(count) selected")
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
            }
        }
        .padding(.horizontal)
    }
}

// Reusable topping row with checkbox
struct ToppingRow: View {
    let topping: Topping
    let isSelected: Bool
    
    var body: some View {
        HStack {
            Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                .foregroundColor(isSelected ? .orange : .secondary)
            Text(topping.label)
                .font(.system(size: 15))
            Spacer()
            Text(topping.isPremium ? "+$1.00" : "FREE")
                .font(.system(size: 13))
                .foregroundColor(topping.isPremium ? .primary : .secondary)
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}
