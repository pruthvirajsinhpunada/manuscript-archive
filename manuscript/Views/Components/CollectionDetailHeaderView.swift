//
//  CollectionDetailHeaderView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct CollectionDetailHeaderView: View {
    let collection: ManuscriptCollection
    let onBack: () -> Void
    
    var body: some View {
        ZStack {
            // Background
            AppColors.headerBackground
            
            VStack(spacing: 0) {
                // Top bar with back button and icons
                topBar
                    .padding(.top, 50)
                
                // Collection info
                collectionInfo
                    .padding(.top, 16)
                    .padding(.bottom, 20)
            }
        }
    }
    
    private var topBar: some View {
        HStack {
            // Back button
            Button(action: onBack) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                    Text("Back")
                        .font(.system(size: 17, weight: .medium))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.3))
                .cornerRadius(10)
            }
            
            Spacer()
            
            // Grid and filter icons
            HStack(spacing: 12) {
                Button(action: {}) {
                    Image(systemName: "square.grid.2x2.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.black.opacity(0.3))
                        .cornerRadius(10)
                }
                
                Button(action: {}) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.black.opacity(0.3))
                        .cornerRadius(10)
                }
            }
        }
        .padding(.horizontal, AppDimensions.horizontalPadding)
    }
    
    private var collectionInfo: some View {
        HStack(alignment: .top, spacing: 16) {
            // Collection thumbnail
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.55, green: 0.45, blue: 0.35), Color(red: 0.45, green: 0.35, blue: 0.25)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 80, height: 80)
                
                Image(systemName: "books.vertical.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.white.opacity(0.5))
            }
            
            // Collection details
            VStack(alignment: .leading, spacing: 8) {
                // Tags row
                HStack(spacing: 8) {
                    // Date badge
                    Text(collection.dateRange)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(AppColors.goldAccent)
                        .cornerRadius(6)
                    
                    // Language tags
                    Text(collection.languages.joined(separator: ", "))
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(6)
                }
                
                // Title
                Text(collection.name)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)
                
                // Description
                Text(collection.description)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.85))
                    .lineLimit(2)
                
                // Location
                HStack(spacing: 4) {
                    Image(systemName: "mappin")
                        .font(.system(size: 12))
                    Text(collection.location)
                        .font(.system(size: 13))
                }
                .foregroundColor(.white.opacity(0.8))
            }
            
            Spacer()
        }
        .padding(.horizontal, AppDimensions.horizontalPadding)
    }
}

#Preview {
    CollectionDetailHeaderView(
        collection: ManuscriptCollection.sampleCollections[0],
        onBack: {}
    )
    .frame(height: 280)
}
