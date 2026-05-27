import SwiftUI

// Screen 16 — Order confirmed
struct ConfirmationView: View {
    @ObservedObject var order: Order
    let total: Double
    @Environment(\.dismiss) private var dismiss
    
    let orderNumber = Int.random(in: 1000...9999)
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Checkmark circle
            ZStack {
                Circle()
                    .fill(Color(red: 0.65, green: 0.46, blue: 0.1))
                    .frame(width: 80, height: 80)
                Image(systemName: "checkmark")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
            }
            
            VStack(spacing: 12) {
                Text("Order in!")
                    .font(.system(size: 36, weight: .bold, design: .serif))
                Text("We're heating up the iron. Your waffles will be ready in about 12 minutes.")
                    .font(.system(size: 15))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            // Order number + total
            HStack(spacing: 0) {
                VStack(spacing: 4) {
                    Text("ORDER")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.secondary)
                    Text("#\(orderNumber)")
                        .font(.system(size: 20, weight: .bold))
                }
                .frame(maxWidth: .infinity)
                .padding()
                
                Divider().frame(height: 50)
                
                VStack(spacing: 4) {
                    Text("TOTAL")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.secondary)
                    Text("$\(total, specifier: "%.2f")")
                        .font(.system(size: 20, weight: .bold))
                }
                .frame(maxWidth: .infinity)
                .padding()
            }
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .padding(.horizontal, 40)
            
            Spacer()
            
            Button(action: {
                order.items.removeAll()
                dismiss()
                dismiss()
            }) {
                Text("Back to main menu")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 0.15, green: 0.1, blue: 0.08))
                    .cornerRadius(14)
            }
            .padding(.horizontal)
            .padding(.bottom, 40)
        }
        .navigationBarHidden(true)
    }
}
