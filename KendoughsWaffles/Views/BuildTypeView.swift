import SwiftUI

// Screen 06 — Build step 1: choose waffle type
struct BuildTypeView: View {
    @ObservedObject var order: Order
    let onDismiss: () -> Void
    @State private var waffleTypes: [WaffleType] = []
    @State private var selected: WaffleType? = nil
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                progressBar(step: 0)
                stepHeader(step: 1, title: "Choose your *waffle*")
                
                ForEach(waffleTypes) { type in
                    SelectionRow(
                        title: type.waffleType.replacingOccurrences(of: "_", with: " ").capitalized,
                        isSelected: selected?.id == type.id
                    )
                    .onTapGesture { selected = type }
                }
                
                NavigationLink(destination: BuildSizeView(order: order, waffleType: selected, onDismiss: onDismiss)) {
                    ContinueButton(enabled: selected != nil)
                }
                .disabled(selected == nil)
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Build Your Own")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            APIService.fetchWaffleTypes { result in
                DispatchQueue.main.async {
                    if case .success(let types) = result { waffleTypes = types }
                }
            }
        }
    }
}
