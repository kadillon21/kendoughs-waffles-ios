//
//  BuildTypeView.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import SwiftUI

// Step 1 of 4 — user picks a waffle type from the API
struct BuildTypeView: View {
    
    @ObservedObject var order: Order
    @State private var waffleTypes: [WaffleType] = []
    @State private var selected: WaffleType? = nil
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                // Progress bar
                HStack(spacing: 6) {
                    ForEach(0..<4) { i in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(i == 0 ? Color(red: 0.15, green: 0.1, blue: 0.08) : Color.gray.opacity(0.3))
                            .frame(height: 4)
                    }
                }
                .padding(.horizontal)
                
                Text("STEP 1 OF 4")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.orange)
                    .padding(.horizontal)
                
                Text("Choose your *waffle*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                // Waffle type rows fetched from API
                ForEach(waffleTypes) { type in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(type.waffleType.replacingOccurrences(of: "_", with: " ").capitalized)
                                .font(.system(size: 16, weight: .semibold))
                        }
                        Spacer()
                        Image(systemName: selected?.id == type.id ? "circle.fill" : "circle")
                            .foregroundColor(.orange)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .onTapGesture { selected = type }
                }
                
                // Continue button — disabled until something selected
                NavigationLink(destination: BuildSizeView(order: order, waffleType: selected)) {
                    Text("Continue")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selected == nil ? Color.gray : Color(red: 0.15, green: 0.1, blue: 0.08))
                        .cornerRadius(14)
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
                    switch result {
                    case .success(let types):
                        print("✅ Got \(types.count) waffle types")
                        waffleTypes = types
                    case .failure(let error):
                        print("❌ Error: \(error)")
                    }
                }
            }
        }
    }
}
