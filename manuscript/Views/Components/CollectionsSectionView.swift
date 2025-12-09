//
//  CollectionsSectionView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct CollectionsSectionView: View {
    let collections: [ManuscriptCollection]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your Collections")
                        .font(AppFonts.sectionTitle())
                        .foregroundColor(AppColors.primaryText)
                    
                    Text("\(collections.count) datasets available for annotation")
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
            
            // Horizontal scrolling grid with 2 rows
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(
                    rows: [
                        GridItem(.fixed(340), spacing: AppDimensions.cardSpacing),
                        GridItem(.fixed(340), spacing: AppDimensions.cardSpacing)
                    ],
                    spacing: AppDimensions.cardSpacing
                ) {
                    ForEach(collections) { collection in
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

#Preview {
    CollectionsSectionView(collections: ManuscriptCollection.sampleCollections)
        .padding(.vertical)
        .background(AppColors.pageBackground)
}
