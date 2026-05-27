import SwiftUI

// Screen 09 — Build step 4: optional stuffing
struct BuildStuffedView: View {
    @ObservedObject var order: Order
    let waffleType: WaffleType?
    let waffleSize: WaffleSize?
    let toppings: [Topping]
    let onDismiss: () -> Void
    @State private var isStuffed = false
    @State private var selectedFilling = "Nutella"
    let fillings = ["Nutella", "Cream Cheese", "Strawberry Jam", "Strawberry"]
    
    var runningTotal: Double {
        basePrice(waffleSize?.waffleSize ?? "") +
        toppings.reduce(0) { $0 + $1.extraCost } +
        (isStuffed ? 1.50 : 0)
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                progressBar(step: 3)
                
                HStack {
                    stepLabel(step: 4)
                    Spacer()
                    Text("Running: $\(runningTotal, specifier: "%.2f")")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                Text("Want it *stuffed?*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                Text("A pocket of something delicious, baked right in.")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                // Stuffed toggle
                HStack {
                    VStack(alignment: .leading) {
                        Text("Make it stuffed")
                            .font(.system(size: 16, weight: .semibold))
                        Text("+$1.50 · Pick a filling below")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    Toggle("", isOn: $isStuffed)
                        .labelsHidden()
                        .tint(Color(red: 0.15, green: 0.1, blue: 0.08))
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
                .padding(.horizontal)
                
                // Filling options
                if isStuffed {
                    Text("FILLING")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    ForEach(fillings, id: \.self) { filling in
                        HStack {
                            Image(systemName: selectedFilling == filling ? "circle.fill" : "circle")
                                .foregroundColor(.orange)
                            Text(filling).font(.system(size: 15))
                            Spacer()
                            Text("$1.50").font(.system(size: 13)).foregroundColor(.secondary)
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .padding(.horizontal)
                        .onTapGesture { selectedFilling = filling }
                    }
                }
                
                // Add to order — calls onDismiss to pop all the way back
                Button(action: addToOrder) {
                    Text("Add to order · $\(runningTotal, specifier: "%.2f")")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0.15, green: 0.1, blue: 0.08))
                        .cornerRadius(14)
                }
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Build Your Own")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func addToOrder() {
        let typeName = waffleType?.waffleType.replacingOccurrences(of: "_", with: " ").capitalized ?? "Waffle"
        let sizeName = waffleSize?.waffleSize.capitalized ?? ""
        let toppingNames = toppings.isEmpty ? "No toppings" : toppings.map { $0.label }.joined(separator: ", ")
        let stuffing = isStuffed ? " · Stuffed: \(selectedFilling)" : ""
        let item = OrderItem(
            name: "\(typeName) Waffle",
            price: runningTotal,
            description: "\(sizeName) · \(toppingNames)\(stuffing)"
        )
        order.items.append(item)
        onDismiss()
    }
}
