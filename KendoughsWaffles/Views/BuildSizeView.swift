import SwiftUI

// Screen 07 — Build step 2: choose waffle size
struct BuildSizeView: View {
    @ObservedObject var order: Order
    let waffleType: WaffleType?
    let onDismiss: () -> Void
    @State private var waffleSizes: [WaffleSize] = []
    @State private var selected: WaffleSize? = nil
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                progressBar(step: 1)
                stepHeader(step: 2, title: "Pick a *size*")
                
                ForEach(waffleSizes) { size in
                    SelectionRow(
                        title: size.waffleSize.capitalized,
                        subtitle: sizePrice(size.waffleSize),
                        isSelected: selected?.id == size.id
                    )
                    .onTapGesture { selected = size }
                }
                
                NavigationLink(destination: BuildToppingsView(order: order, waffleType: waffleType, waffleSize: selected, onDismiss: onDismiss)) {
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
            APIService.fetchWaffleSizes { result in
                DispatchQueue.main.async {
                    if case .success(let sizes) = result { waffleSizes = sizes }
                }
            }
        }
    }
    
    func sizePrice(_ size: String) -> String {
        switch size {
        case "MINI": return "$5.00"
        case "REGULAR": return "$7.00"
        case "LARGE": return "$9.00"
        default: return ""
        }
    }
}
