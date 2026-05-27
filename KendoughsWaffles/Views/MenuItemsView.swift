import SwiftUI

// Screen 18 — Full menu reference
struct MenuItemsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Everything we *serve*")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.horizontal)
                
                Text("Greyed items are sold out today")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                menuSection("SIGNATURE WAFFLES") {
                    menuRow("The Classic Ken", detail: "Buttermilk · Butter, Maple Syrup", price: "$8.00")
                    menuRow("The Nutella Dream", detail: "Belgian · Nutella, Fresh Strawberries, Whipped Cream · Stuffed: Nutella", price: "$12.00")
                    menuRow("The Sunrise", detail: "Churro · Bacon Crumbles, Maple Syrup, Powdered Sugar", price: "$11.00")
                    menuRow("The Red Royale", detail: "Red Velvet · Ice Cream, Fresh Blueberries, Cookie Butter · Stuffed: Cream Cheese", price: "$13.00")
                }
                
                menuSection("WAFFLE TYPES") {
                    simpleRow("Classic", detail: "Buttermilk, golden, crisp edges")
                    simpleRow("Belgian", detail: "Deep pockets for max syrup")
                    simpleRow("Liège", detail: "Pearl sugar, caramelized crust")
                    simpleRow("Churro", detail: "Cinnamon-sugar, warm spice")
                    simpleRow("Red Velvet", detail: "Cocoa-kissed, bold color")
                }
                
                menuSection("SIZES") {
                    priceRow("Mini", price: "$5.00")
                    priceRow("Regular", price: "$7.00")
                    priceRow("Large", price: "$9.00")
                }
                
                menuSection("DRINKS") {
                    priceRow("Small", price: "$2.00")
                    priceRow("Medium", price: "$2.50")
                    priceRow("Large", price: "$3.00")
                }
                
                menuSection("SIDES") {
                    priceRow("Hash Browns", price: "$1.50")
                    priceRow("Waffle Fries", price: "$1.50")
                    priceRow("Bacon", price: "$2.00")
                    priceRow("Fruit Cup", price: "$2.00")
                }
            }
            .padding(.top)
            .padding(.bottom, 40)
        }
        .navigationTitle("Menu Items")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func menuSection(_ title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.secondary)
                .padding(.horizontal)
                .padding(.bottom, 8)
            VStack(spacing: 0) {
                content()
            }
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .padding(.horizontal)
        }
    }
    
    func menuRow(_ name: String, detail: String, price: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(name).font(.system(size: 15, weight: .semibold))
                    Text(detail).font(.system(size: 12)).foregroundColor(.secondary)
                }
                Spacer()
                Text(price).font(.system(size: 14, weight: .semibold))
            }
            .padding()
            Divider().padding(.horizontal)
        }
    }
    
    func simpleRow(_ name: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text(name).font(.system(size: 15, weight: .semibold))
                Text(detail).font(.system(size: 12)).foregroundColor(.secondary)
            }
            .padding()
            Divider().padding(.horizontal)
        }
    }
    
    func priceRow(_ name: String, price: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text(name).font(.system(size: 15))
                Spacer()
                Text(price).font(.system(size: 14)).foregroundColor(.secondary)
            }
            .padding()
            Divider().padding(.horizontal)
        }
    }
}
