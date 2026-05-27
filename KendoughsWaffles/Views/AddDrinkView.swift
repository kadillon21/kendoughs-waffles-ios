import SwiftUI

// Screen 12 — Add a drink to the order
struct AddDrinkView: View {
    @ObservedObject var order: Order
    let onDismiss: () -> Void
    @State private var drinks: [Drink] = []
    @State private var selectedFlavor: String? = nil
    @State private var selectedDrink: Drink? = nil
    
    // Get unique flavor names from drink list
    var flavors: [String] {
        Array(Set(drinks.map { $0.name.components(separatedBy: " - ").first ?? $0.name })).sorted()
    }
    
    // Get sizes for selected flavor
    var sizes: [Drink] {
        guard let flavor = selectedFlavor else { return [] }
        return drinks.filter { $0.name.hasPrefix(flavor) }.sorted { $0.price < $1.price }
    }
    
    var canAdd: Bool { selectedDrink != nil }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Wash it *down*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                // Flavor picker
                Text("FLAVOR")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                VStack(spacing: 0) {
                    ForEach(flavors, id: \.self) { flavor in
                        HStack {
                            Image(systemName: selectedFlavor == flavor ? "circle.fill" : "circle")
                                .foregroundColor(.orange)
                            Text(flavor).font(.system(size: 15))
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 14)
                        .background(Color(.systemBackground))
                        .onTapGesture {
                            selectedFlavor = flavor
                            selectedDrink = nil
                        }
                        Divider().padding(.horizontal)
                    }
                }
                .cornerRadius(12)
                .padding(.horizontal)
                
                // Size picker (appears after flavor selected)
                if selectedFlavor != nil {
                    Text("SIZE")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    VStack(spacing: 0) {
                        ForEach(sizes) { drink in
                            HStack {
                                Image(systemName: selectedDrink?.id == drink.id ? "circle.fill" : "circle")
                                    .foregroundColor(.orange)
                                Text(drink.name.components(separatedBy: " - ").last ?? "")
                                    .font(.system(size: 15))
                                Spacer()
                                Text("$\(drink.price, specifier: "%.2f")")
                                    .font(.system(size: 14))
                                    .foregroundColor(.secondary)
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 14)
                            .background(Color(.systemBackground))
                            .onTapGesture { selectedDrink = drink }
                            Divider().padding(.horizontal)
                        }
                    }
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
                
                Button(action: addDrink) {
                    Text(canAdd ? "Add to order" : "Pick a flavor and size")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(canAdd ? Color(red: 0.15, green: 0.1, blue: 0.08) : Color.gray)
                        .cornerRadius(14)
                }
                .disabled(!canAdd)
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Add a Drink")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            APIService.fetchDrinks { result in
                DispatchQueue.main.async {
                    if case .success(let d) = result { drinks = d }
                }
            }
        }
    }
    
    func addDrink() {
        guard let drink = selectedDrink else { return }
        let flavorName = drink.name.components(separatedBy: " - ").first ?? drink.name
        let sizeName = drink.name.components(separatedBy: " - ").last ?? ""
        let item = OrderItem(
            name: flavorName,
            price: drink.price,
            description: "\(sizeName) · $\(String(format: "%.2f", drink.price))"
        )
        order.items.append(item)
        onDismiss()
    }
}
