//
//  AddWaffleView.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import SwiftUI

struct AddWaffleView: View {
    @ObservedObject var order: Order
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                NavigationLink(destination: BuildTypeView(order: order)) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("FROM SCRATCH")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.orange)
                            Text("Build Your Own")
                                .font(.system(size: 22, weight: .bold, design: .serif))
                            Text("Pick your type, size, toppings and stuffing.")
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.secondary)
                    }
                    .padding(20)
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 4)
                    .padding(.horizontal)
                }
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("CURATED")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.orange)
                            Text("Signature Waffles")
                                .font(.system(size: 22, weight: .bold, design: .serif))
                            Text("Chef-built classics, ready to go.")
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.secondary)
                    }
                    .padding(20)
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 4)
                    .padding(.horizontal)
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("TODAY ONLY")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.white.opacity(0.7))
                            Text("Daily Special")
                                .font(.system(size: 22, weight: .bold, design: .serif))
                            Text("The Red Royale - $13.00")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.8))
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.secondary)
                    }
                    .padding(20)
                    .background(Color(red: 0.55, green: 0.1, blue: 0.2))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 4)
                    .padding(.horizontal)
                }
                .padding(.top)
            }
    .navigationTitle("Add a Waffle")
    .navigationBarTitleDisplayMode(.inline)
    }

}

