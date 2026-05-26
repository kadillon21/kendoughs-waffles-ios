//
//  SplashView.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import SwiftUI

struct SplashView: View {
    
    @State private var navigateToHome = false
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color(red: 0.847, green: 0.606, blue: 0.227)
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    Text("🧇")
                        .font(.system(size: 48, weight: .bold, design: .serif))
                    
                    Text("Ken-dough's")
                        .font(.system(size: 48, weight: .bold, design: .serif))
                        .foregroundColor(.white)
                    
                    Text("WAFFLES")
                        .font(.system(size: 16, weight: .semibold))
                        .tracking(6)
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text("Fresh waffles, your way.")
                        .font(.system(size: 16, design: .serif))
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.top, 8)
                }
                
                VStack {
                    Spacer()
                    Text("• Tap anywhere to begin")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.bottom, 40)
                }
            }
            .onTapGesture {
                navigateToHome = true
            }
//            .navigationDestination(isPresented: $navigateToHome) {
//                HomeView()
//            }
        }
    }
}
