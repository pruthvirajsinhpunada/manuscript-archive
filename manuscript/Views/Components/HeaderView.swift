//
//  HeaderView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        ZStack {
            // Background with diagonal stripes pattern
            headerBackground
            
            // Content
            VStack(alignment: .leading, spacing: 8) {
                // Logo
                HStack(spacing: 8) {
                    Image(systemName: "doc.text.fill")
                        .font(.system(size: 16))
                        .foregroundColor(AppColors.goldAccent)
                    
                    Text("DigiScript AI")
                        .font(AppFonts.logoFont())
                        .foregroundColor(AppColors.goldAccent)
                        .tracking(1.5)
                }
                
                Spacer().frame(height: 8)
                
                // Welcome text
                Text("Welcome Andrea !!!")
                    .font(AppFonts.titleFont())
                    .foregroundColor(AppColors.lightText)
                
                Text("Continue your research journey through ancient manuscripts")
                    .font(AppFonts.subtitleFont())
                    .foregroundColor(AppColors.lightText.opacity(0.85))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, AppDimensions.horizontalPadding)
            .padding(.top, 60)
            .padding(.bottom, 32)
        }
    }
    
    private var headerBackground: some View {
        ZStack {
            // Beautiful gradient background - no stripes
            LinearGradient(
                colors: [
                    Color(red: 0.18, green: 0.10, blue: 0.35),
                    Color(red: 0.12, green: 0.15, blue: 0.40),
                    Color(red: 0.08, green: 0.12, blue: 0.28)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            // Subtle glow overlay at top
            VStack {
                LinearGradient(
                    colors: [
                        AppColors.purpleAccent.opacity(0.15),
                        Color.clear
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 100)
                Spacer()
            }
        }
    }
}

#Preview {
    HeaderView()
        .frame(height: 220)
}
