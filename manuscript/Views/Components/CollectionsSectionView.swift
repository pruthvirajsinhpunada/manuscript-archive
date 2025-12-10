//
//  CollectionsSectionView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct CollectionsSectionView: View {
    let collections: [ManuscriptCollection]
    var searchText: String = ""
    
    // Filter collections based on search text
    var filteredCollections: [ManuscriptCollection] {
        if searchText.isEmpty {
            return collections
        }
        return collections.filter { collection in
            collection.name.lowercased().contains(searchText.lowercased()) ||
            collection.description.lowercased().contains(searchText.lowercased()) ||
            collection.location.lowercased().contains(searchText.lowercased()) ||
            collection.languages.joined(separator: " ").lowercased().contains(searchText.lowercased())
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your Collections")
                        .font(AppFonts.sectionTitle())
                        .foregroundColor(AppColors.primaryText)
                    
                    Text("\(filteredCollections.count) datasets available for annotation")
                        .font(AppFonts.sectionSubtitle())
                        .foregroundColor(AppColors.secondaryText)
                }
                
                Spacer()
                
                // View All button
                Button(action: {}) {
                    HStack(spacing: 4) {
                        Text("View All")
                            .font(.system(size: 16, weight: .medium))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(AppColors.goldAccent)
                }
            }
            .padding(.horizontal, AppDimensions.horizontalPadding)
            
            // Show message if no results
            if filteredCollections.isEmpty && !searchText.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 40))
                        .foregroundColor(AppColors.secondaryText.opacity(0.5))
                    
                    Text("No collections found for \"\(searchText)\"")
                        .font(.system(size: 16))
                        .foregroundColor(AppColors.secondaryText)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 60)
            } else {
                // Horizontal scrolling grid with 2 rows
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHGrid(
                        rows: [
                            GridItem(.fixed(340), spacing: AppDimensions.cardSpacing),
                            GridItem(.fixed(340), spacing: AppDimensions.cardSpacing)
                        ],
                        spacing: AppDimensions.cardSpacing
                    ) {
                        ForEach(filteredCollections) { collection in
                            NavigationLink(destination: CollectionDetailView(collection: collection)) {
                                CollectionCardView(collection: collection)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, AppDimensions.horizontalPadding)
                }
            }
        }
    }
}

#Preview {
    CollectionsSectionView(collections: ManuscriptCollection.sampleCollections)
        .padding(.vertical)
        .background(AppColors.pageBackground)
}
