import SwiftUI

// Screen 13 — Add a side to the order
struct AddSideView: View {
    @ObservedObject var order: Order
    let onDismiss: () -> Void
    @State private var sides: [Side] = []
    @State private var selected: Side? = nil
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Add a *side*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                Text("One side at a time. Add more from the order screen.")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    ForEach(sides) { side in
                        SideCard(side: side, isSelected: selected?.id == side.id)
                            .onTapGesture {
                                if side.stockCount > 0 { selected = side }
                            }
                    }
                }
                .padding(.horizontal)
                
                Button(action: addSide) {
                    Text(selected != nil ? "Add \(selected!.name) to order" : "Pick a side")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selected != nil ? Color(red: 0.15, green: 0.1, blue: 0.08) : Color.gray)
                        .cornerRadius(14)
                }
                .disabled(selected == nil)
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Add a Side")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            APIService.fetchSides { result in
                DispatchQueue.main.async {
                    if case .success(let s) = result { sides = s }
                }
            }
        }
    }
    
    func addSide() {
        guard let side = selected else { return }
        let item = OrderItem(
            name: side.name,
            price: side.price,
            description: "$\(String(format: "%.2f", side.price))"
        )
        order.items.append(item)
        onDismiss()
    }
}

// Grid card for each side item
struct SideCard: View {
    let side: Side
    let isSelected: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Spacer()
            if side.stockCount == 0 {
                Text("SOLD OUT")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.red)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(6)
            }
            Text(side.name)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(side.stockCount == 0 ? .secondary : .primary)
            Text("$\(side.price, specifier: "%.2f")")
                .font(.system(size: 13))
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 120, alignment: .leading)
        .background(isSelected ? Color.orange.opacity(0.1) : Color(.systemBackground))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isSelected ? Color.orange : Color.clear, lineWidth: 2)
        )
        .opacity(side.stockCount == 0 ? 0.6 : 1.0)
    }
}
