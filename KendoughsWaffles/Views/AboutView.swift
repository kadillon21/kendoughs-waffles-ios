import SwiftUI

// Screen 19 — About Ken-dough's
struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Brand card
                ZStack(alignment: .bottomLeading) {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(red: 0.65, green: 0.46, blue: 0.1))
                        .frame(height: 160)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Ken-dough's")
                            .font(.system(size: 24, weight: .bold, design: .serif))
                            .foregroundColor(.white)
                        Text("Fresh waffles,\nyour way.")
                            .font(.system(size: 18, design: .serif))
                            .foregroundColor(.white.opacity(0.9))
                        Text("EST. 2024 · PORTLAND, OR")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white.opacity(0.6))
                            .tracking(1)
                    }
                    .padding(20)
                }
                .padding(.horizontal)
                
                Text("Ken-dough's Waffles is your go-to spot for fresh, made-to-order waffles.")
                    .font(.system(size: 17, design: .serif))
                    .padding(.horizontal)
                
                Text("Whether you're keeping it classic or going all out with a stuffed Red Royale, every waffle is crafted just for you. Come hungry. Leave happy.")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                Text("VISIT US")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                VStack(spacing: 0) {
                    infoRow("📍", label: "ADDRESS", value: "1240 SE Division St, Portland")
                    Divider().padding(.horizontal)
                    infoRow("🕐", label: "HOURS", value: "Mon–Sun · 7AM–2PM")
                    Divider().padding(.horizontal)
                    infoRow("📞", label: "CALL", value: "(503) 555-WAFL")
                }
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .padding(.horizontal)
                
                Text("THE FINE PRINT")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                VStack(spacing: 0) {
                    infoRow("🌿", label: "SOURCING", value: "Local flour, real maple")
                    Divider().padding(.horizontal)
                    infoRow("🐄", label: "DAIRY", value: "Local farms, fresh daily")
                }
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
            .padding(.top)
        }
        .navigationTitle("About Us")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func infoRow(_ icon: String, label: String, value: String) -> some View {
        HStack {
            Text(icon).font(.system(size: 20)).frame(width: 40)
            VStack(alignment: .leading, spacing: 2) {
                Text(label).font(.system(size: 10, weight: .semibold)).foregroundColor(.secondary)
                Text(value).font(.system(size: 14, weight: .semibold))
            }
            Spacer()
        }
        .padding()
    }
}
