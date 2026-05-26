//
//  BuildSizeView.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import SwiftUI

// Step 2 of 4 — user picks a waffle size
struct BuildSizeView: View {
    
    @ObservedObject var order: Order
    let waffleType: WaffleType?
    
    @State private var waffleSizes: [WaffleSize] = []
    @State private var selected: WaffleSize? = nil
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                // Progress bar
                HStack(spacing: 6) {
                    ForEach(0..<4) { i in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(i < 2 ? Color(red: 0.15, green: 0.1, blue: 0.08) : Color.gray.opacity(0.3))
                            .frame(height: 4)
                    }
                }
                .padding(.horizontal)
                
                Text("STEP 2 OF 4")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.orange)
                    .padding(.horizontal)
                
                Text("Pick a *size*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                ForEach(waffleSizes) { size in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(size.waffleSize.capitalized)
                                .font(.system(size: 16, weight: .semibold))
                        }
                        Spacer()
                        Image(systemName: selected?.id == size.id ? "circle.fill" : "circle")
                            .foregroundColor(.orange)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .onTapGesture { selected = size }
                }
                
                // NavigationLink(destination: BuildToppingsView(order: order, waffleType: waffleType, waffleSize: selected)) {
                    Text("Continue")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selected == nil ? Color.gray : Color(red: 0.15, green: 0.1, blue: 0.08))
                        .cornerRadius(14)
                // }
                // .disabled(selected == nil)
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Build Your Own")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            APIService.fetchWaffleSizes { result in
                DispatchQueue.main.async {
                    if case .success(let sizes) = result {
                        waffleSizes = sizes
                    }
                }
            }
        }
    }
}
