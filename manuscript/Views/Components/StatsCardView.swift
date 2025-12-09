//
//  StatsCardView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

enum StatsType {
    case collections
    case manuscripts
    case completed
    
    var icon: String {
        switch self {
        case .collections: return "chart.bar.fill"
        case .manuscripts: return "book.fill"
        case .completed: return "checkmark.circle.fill"
        }
    }
    
    var iconColor: Color {
        switch self {
        case .collections: return AppColors.goldAccent
        case .manuscripts: return AppColors.tealAccent
        case .completed: return AppColors.pinkAccent
        }
    }
    
    var iconBackgroundColor: Color {
        switch self {
        case .collections: return AppColors.goldAccent.opacity(0.15)
        case .manuscripts: return AppColors.tealAccent.opacity(0.15)
        case .completed: return AppColors.pinkAccent.opacity(0.15)
        }
    }
    
    var label: String {
        switch self {
        case .collections: return "Collections"
        case .manuscripts: return "Total Manuscripts"
        case .completed: return "Completed"
        }
    }
}

struct StatsCardView: View {
    let type: StatsType
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(type.iconBackgroundColor)
                    .frame(width: 44, height: 44)
                
                Image(systemName: type.icon)
                    .font(.system(size: 20))
                    .foregroundColor(type.iconColor)
            }
            .padding(.bottom, 16)
            
            Spacer()
            
            // Value
            Text(value)
                .font(AppFonts.statsNumber())
                .foregroundColor(AppColors.primaryText)
                .padding(.bottom, 4)
            
            // Label
            Text(type.label)
                .font(AppFonts.statsLabel())
                .foregroundColor(AppColors.secondaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: AppDimensions.statsCardHeight)
        .padding(20)
        .background(AppColors.cardBackground)
        .cornerRadius(AppDimensions.cardCornerRadius)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }
}

struct StatsCardsRow: View {
    var body: some View {
        HStack(spacing: AppDimensions.cardSpacing) {
            StatsCardView(type: .collections, value: "8")
            StatsCardView(type: .manuscripts, value: "1,290")
            StatsCardView(type: .completed, value: "0%")
        }
        .padding(.horizontal, AppDimensions.horizontalPadding)
    }
}

#Preview {
    StatsCardsRow()
        .padding(.vertical)
        .background(AppColors.pageBackground)
}
