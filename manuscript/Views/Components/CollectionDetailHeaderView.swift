//
//  CollectionDetailHeaderView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

// Sort options enum
enum SortOption: String, CaseIterable {
    case nameAsc = "Name (A-Z)"
    case nameDesc = "Name (Z-A)"
    case dateAsc = "Date (Oldest)"
    case dateDesc = "Date (Newest)"
    case statusPending = "Status: Pending First"
    case statusCompleted = "Status: Completed First"
}

struct CollectionDetailHeaderView: View {
    let collection: ManuscriptCollection
    let onBack: () -> Void
    @Binding var isGridView: Bool
    @Binding var sortOption: SortOption
    
    @State private var showSortMenu = false
    
    var body: some View {
        ZStack(alignment: .top) {
            // Background - Dark blue gradient like home page
            LinearGradient(
                colors: [
                    Color(red: 0.18, green: 0.10, blue: 0.35),
                    Color(red: 0.12, green: 0.15, blue: 0.40),
                    Color(red: 0.08, green: 0.12, blue: 0.28)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            VStack(spacing: 0) {
                // Top bar with back button and icons
                topBar
                    .padding(.top, 50)
                
                // Collection info
                collectionInfo
                    .padding(.top, 12)
                    .padding(.bottom, 16)
            }
        }
        .frame(height: 220) // Fixed height to prevent expansion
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
                .background(Color.white.opacity(0.15))
                .cornerRadius(10)
            }
            
            Spacer()
            
            // Grid and filter icons
            HStack(spacing: 12) {
                // Grid/List Toggle Button
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isGridView.toggle()
                    }
                }) {
                    Image(systemName: isGridView ? "square.grid.2x2.fill" : "list.bullet")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(10)
                }
                
                // Sort/Filter Menu Button
                Menu {
                    ForEach(SortOption.allCases, id: \.self) { option in
                        Button(action: {
                            sortOption = option
                        }) {
                            HStack {
                                Text(option.rawValue)
                                if sortOption == option {
                                    Image(systemName: "checkmark")
                                }
                            }
                        }
                    }
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(10)
                }
            }
        }
        .padding(.horizontal, AppDimensions.horizontalPadding)
    }
    
    private var collectionInfo: some View {
        HStack(alignment: .top, spacing: 16) {
            // Collection thumbnail
            Group {
                if let uiImage = UIImage(named: collection.imageName) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(
                                LinearGradient(
                                    colors: [AppColors.purpleAccent, AppColors.tealAccent],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 80, height: 80)
                        
                        Image(systemName: "books.vertical.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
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
        onBack: {},
        isGridView: .constant(true),
        sortOption: .constant(.nameAsc)
    )
    .frame(height: 280)
}
