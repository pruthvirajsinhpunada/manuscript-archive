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
                    
                    Text("MANUSCRIPT ARCHIVE")
                        .font(AppFonts.logoFont())
                        .foregroundColor(AppColors.goldAccent)
                        .tracking(1.5)
                }
                
                Spacer().frame(height: 8)
                
                // Welcome text
                Text("Welcome Back, Scholar")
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
        GeometryReader { geometry in
            ZStack {
                // Base color
                AppColors.headerBackground
                
                // Diagonal stripes pattern
                Canvas { context, size in
                    let stripeWidth: CGFloat = 40
                    let stripeSpacing: CGFloat = 60
                    
                    for i in stride(from: -size.height, to: size.width + size.height, by: stripeSpacing) {
                        var path = Path()
                        path.move(to: CGPoint(x: i, y: 0))
                        path.addLine(to: CGPoint(x: i + size.height, y: size.height))
                        path.addLine(to: CGPoint(x: i + size.height + stripeWidth, y: size.height))
                        path.addLine(to: CGPoint(x: i + stripeWidth, y: 0))
                        path.closeSubpath()
                        
                        context.fill(path, with: .color(AppColors.headerPattern.opacity(0.3)))
                    }
                }
            }
        }
    }
}

#Preview {
    HeaderView()
        .frame(height: 220)
}
