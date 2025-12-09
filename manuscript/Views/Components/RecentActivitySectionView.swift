//
//  RecentActivitySectionView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct RecentActivitySectionView: View {
    let activities: [Activity]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section header
            Text("Recent Activity")
                .font(AppFonts.sectionTitle())
                .foregroundColor(AppColors.primaryText)
                .padding(.horizontal, AppDimensions.horizontalPadding)
            
            // Activity list in a card
            VStack(spacing: 16) {
                ForEach(Array(activities.enumerated()), id: \.element.id) { index, activity in
                    ActivityRowView(activity: activity)
                    
                    // Divider (except for last item)
                    if index < activities.count - 1 {
                        Divider()
                            .background(Color.gray.opacity(0.2))
                    }
                }
            }
            .padding(20)
            .background(AppColors.cardBackground)
            .cornerRadius(AppDimensions.cardCornerRadius)
            .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
            .padding(.horizontal, AppDimensions.horizontalPadding)
        }
    }
}


#Preview {
    let testActivities = [
        Activity(
            id: UUID(),
            type: .annotationCompleted,
            subtitle: "001_felix_felicianus.jpg",
            timestamp: Date().addingTimeInterval(-3600)
        )
    ]
    
    return RecentActivitySectionView(activities: testActivities)
        .padding(.vertical)
        .background(AppColors.pageBackground)
}
