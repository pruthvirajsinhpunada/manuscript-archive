//
//  StatsFilterBarView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

enum FilterOption: String, CaseIterable {
    case total = "Total"
    case pending = "Pending"
    case inProgress = "In Progress"
    case completed = "Completed"
}

struct StatsFilterBarView: View {
    @Binding var selectedFilter: FilterOption
    @Binding var searchText: String
    let stats: (total: Int, pending: Int, inProgress: Int, completed: Int)
    
    var body: some View {
        HStack(spacing: 12) {
            // Filter pills
            HStack(spacing: 8) {
                filterPill(option: .total, count: stats.total)
                filterPill(option: .pending, count: stats.pending)
                filterPill(option: .inProgress, count: stats.inProgress)
                filterPill(option: .completed, count: stats.completed)
            }
            
            Spacer()
            
            // Search bar
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 14))
                    .foregroundColor(AppColors.secondaryText)
                
                TextField("Search by filename...", text: $searchText)
                    .font(.system(size: 14))
                    .foregroundColor(AppColors.primaryText)
            }
            .padding(.horizontal, 14)
            .frame(width: 220, height: 40)
            .background(AppColors.cardBackground)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
        .padding(.horizontal, AppDimensions.horizontalPadding)
        .padding(.vertical, 16)
    }
    
    private func filterPill(option: FilterOption, count: Int) -> some View {
        let isSelected = selectedFilter == option
        
        return Button(action: {
            selectedFilter = option
        }) {
            HStack(spacing: 6) {
                Text("\(count)")
                    .font(.system(size: 16, weight: .bold))
                Text(option.rawValue)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : AppColors.primaryText)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                isSelected
                    ? AnyView(LinearGradient(
                        colors: [
                            Color(red: 0.18, green: 0.10, blue: 0.35),
                            Color(red: 0.12, green: 0.15, blue: 0.40)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ))
                    : AnyView(AppColors.cardBackground)
            )
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.clear : Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
    }
}

#Preview {
    StatsFilterBarView(
        selectedFilter: .constant(.total),
        searchText: .constant(""),
        stats: (50, 27, 7, 16)
    )
    .background(AppColors.pageBackground)
}
