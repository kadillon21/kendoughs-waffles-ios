//
//  OrderView.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import SwiftUI

struct OrderView: View {
    
    @ObservedObject var order: Order
    
    var body: some View {
        ScrollView {
            VStack{
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(red: 0.15, green: 0.1, blue: 0.08))
                    VStack(alignment: .leading){
                        Text("RUNNING TOTAL")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white)
                        Text("$\(order.total, specifier: "%.2f")")
                            .font(.system(size: 48, weight: .bold, design: .serif))
                            .foregroundColor(.white.opacity(0.6))
                        Text("\(order.itemCount) items in cart")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(height: 140)
                .padding(.horizontal)
                
                Text("ADD TO ORDER")
                HStack(spacing: 12) {
                    NavigationLink(destination: AddWaffleView(order: order)) {
                        OrderButtonView(icon: "🧇", label: "Waffle")
                    }
                    
//                    NavigationLink(destination: AddDrinkView()) {
//                        OrderButtonView(icon: "", label: "Drink")
//                    }
//                    
//                    NavigationLink(destination: AddSideView()) {
//                        OrderButtonView(icon: "🧇", label: "Side")
//                    }
                
                }
                Text("YOUR ITEMS")
                ForEach(order.items){ item in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(item.name).font(.system(size: 16, weight: .semibold))
                            Text(item.description).font(.system(size: 13)).foregroundColor(.secondary)
                        }
                        Spacer()
                        Text("$\(item.price, specifier: "%.2f")")
                    }
                    .padding(.horizontal)
                }
                
                Button(action: {}) {
                    Text("Checkout · $\(order.total, specifier: "%.2f")")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0.15, green: 0.1, blue: 0.08))
                        .cornerRadius(14)
                }
                .padding(.horizontal)
            }
        }
    }
}
    
    struct OrderButtonView: View{
        let icon: String
        let label: String
        
        var body: some View{
            VStack(spacing: 8) {
                Text(icon).font(.system(size: 28))
                Text(label).font(.system(size: 14, weight: .semibold))
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
        }
        
}
