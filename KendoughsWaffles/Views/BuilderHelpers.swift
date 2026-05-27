import SwiftUI

// MARK: - Shared builder helper functions

// Progress bar showing current step (0-3)
func progressBar(step: Int) -> some View {
    HStack(spacing: 6) {
        ForEach(0..<4) { i in
            RoundedRectangle(cornerRadius: 4)
                .fill(i <= step ? Color(red: 0.15, green: 0.1, blue: 0.08) : Color.gray.opacity(0.3))
                .frame(height: 4)
        }
    }
    .padding(.horizontal)
}

// Step label e.g. "STEP 1 OF 4"
func stepLabel(step: Int) -> some View {
    Text("STEP \(step) OF 4")
        .font(.system(size: 12, weight: .semibold))
        .foregroundColor(.orange)
        .padding(.horizontal)
}

// Step header with progress bar and title
func stepHeader(step: Int, title: String) -> some View {
    VStack(alignment: .leading, spacing: 8) {
        stepLabel(step: step)
        Text(LocalizedStringKey(title))
            .font(.system(size: 28, weight: .bold, design: .serif))
            .padding(.horizontal)
    }
}

// Base price from waffle size string
func basePrice(_ size: String) -> Double {
    switch size {
    case "MINI": return 5.0
    case "REGULAR": return 7.0
    case "LARGE": return 9.0
    default: return 7.0
    }
}

// MARK: - Shared subviews

// Radio-style selection row
struct SelectionRow: View {
    let title: String
    var subtitle: String? = nil
    let isSelected: Bool
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.system(size: 16, weight: .semibold))
                if let sub = subtitle {
                    Text(sub).font(.system(size: 13)).foregroundColor(.secondary)
                }
            }
            Spacer()
            Image(systemName: isSelected ? "circle.fill" : "circle")
                .foregroundColor(.orange)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

// Continue button — grey when disabled
struct ContinueButton: View {
    let enabled: Bool
    
    var body: some View {
        Text("Continue")
            .font(.system(size: 17, weight: .semibold))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(enabled ? Color(red: 0.15, green: 0.1, blue: 0.08) : Color.gray)
            .cornerRadius(14)
    }
}
