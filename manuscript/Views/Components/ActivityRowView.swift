//
//  ActivityRowView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct ActivityRowView: View {
    let activity: Activity
    
    var body: some View {
        HStack(spacing: 16) {
            // Activity icon
            ZStack {
                Circle()
                    .fill(AppColors.orangeAccent.opacity(0.15))
                    .frame(width: 44, height: 44)
                
                Image(systemName: "clock.fill")
                    .font(.system(size: 18))
                    .foregroundColor(AppColors.orangeAccent)
            }
            
            // Title and subtitle
            VStack(alignment: .leading, spacing: 2) {
                Text(activity.title)
                    .font(AppFonts.activityTitle())
                    .foregroundColor(AppColors.primaryText)
                
                Text(activity.subtitle)
                    .font(AppFonts.activitySubtitle())
                    .foregroundColor(AppColors.secondaryText)
            }
            
            Spacer()
            
            // Timestamp
            Text(activity.timeAgo)
                .font(.system(size: 14))
                .foregroundColor(AppColors.secondaryText)
        }
        .padding(.vertical, 4)
    }
}


#Preview {
    let testActivity = Activity(
        id: UUID(),
        type: .annotationCompleted,
        subtitle: "001_felix_felicianus.jpg",
        timestamp: Date().addingTimeInterval(-3600) // 1 hour ago
    )
    
    return VStack {
        ActivityRowView(activity: testActivity)
    }
    .padding()
    .background(AppColors.cardBackground)
}
