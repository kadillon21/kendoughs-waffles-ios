import SwiftUI

// Root entry point — owns the Order and NavigationStack
struct RootView: View {
    @StateObject private var order = Order()
    @State private var showHome = false
    
    var body: some View {
        if showHome {
            NavigationStack {
                HomeView(order: order)
            }
        } else {
            SplashView(showHome: $showHome)
        }
    }
}
