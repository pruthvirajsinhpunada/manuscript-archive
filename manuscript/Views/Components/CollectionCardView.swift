//
//  CollectionCardView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct CollectionCardView: View {
    let collection: ManuscriptCollection
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Image with date badge
            imageSection
            
            // Content
            VStack(alignment: .leading, spacing: 8) {
                // Title
                Text(collection.name)
                    .font(AppFonts.cardTitle())
                    .foregroundColor(AppColors.primaryText)
                    .lineLimit(1)
                
                // Description
                Text(collection.description)
                    .font(AppFonts.cardDescription())
                    .foregroundColor(AppColors.secondaryText)
                    .lineLimit(2)
                
                // Languages and Location
                HStack(spacing: 4) {
                    // Languages
                    Text(collection.languages.joined(separator: ", "))
                        .font(AppFonts.cardTags())
                        .foregroundColor(AppColors.goldAccent)
                    
                    Text("•")
                        .foregroundColor(AppColors.secondaryText)
                    
                    // Location
                    Text(collection.location)
                        .font(AppFonts.cardLocation())
                        .foregroundColor(AppColors.secondaryText)
                        .lineLimit(1)
                }
                
                Spacer().frame(height: 8)
                
                // Progress section
                progressSection
            }
            .padding(16)
        }
        .frame(width: AppDimensions.collectionCardWidth)
        .background(AppColors.cardBackground)
        .cornerRadius(AppDimensions.cardCornerRadius)
        .shadow(color: Color.black.opacity(0.06), radius: 10, x: 0, y: 4)
    }
    
    private var imageSection: some View {
        ZStack(alignment: .bottomLeading) {
            // Placeholder image with gradient
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.45, green: 0.35, blue: 0.25),
                            Color(red: 0.55, green: 0.45, blue: 0.35)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: AppDimensions.collectionCardImageHeight)
                .overlay(
                    // Book/Scroll icon as placeholder
                    Image(systemName: "books.vertical.fill")
                        .font(.system(size: 40))
                        .foregroundColor(.white.opacity(0.3))
                )
            
            // Date badge
            Text(collection.dateRange)
                .font(AppFonts.cardBadge())
                .foregroundColor(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(AppColors.goldAccent)
                .cornerRadius(6)
                .padding(12)
        }
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: AppDimensions.cardCornerRadius,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: AppDimensions.cardCornerRadius
            )
        )
    }
    
    private var progressSection: some View {
        VStack(spacing: 6) {
            // Progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background
                    RoundedRectangle(cornerRadius: 3)
                        .fill(AppColors.progressBackground)
                    
                    // Progress
                    RoundedRectangle(cornerRadius: 3)
                        .fill(AppColors.greenProgress)
                        .frame(width: geometry.size.width * (collection.progressPercentage / 100))
                }
            }
            .frame(height: AppDimensions.progressBarHeight)
            
            // Progress text
            HStack {
                Text(collection.progressText)
                    .font(AppFonts.progressText())
                    .foregroundColor(AppColors.secondaryText)
                
                Spacer()
                
                Text(collection.percentageText)
                    .font(AppFonts.progressText())
                    .foregroundColor(AppColors.greenProgress)
                    .fontWeight(.medium)
            }
        }
    }
}

#Preview {
    CollectionCardView(collection: ManuscriptCollection.sampleCollections[0])
        .padding()
        .background(AppColors.pageBackground)
}
