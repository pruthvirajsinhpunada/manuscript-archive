//
//  ManuscriptGridView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct ManuscriptGridView: View {
    let manuscripts: [Manuscript]
    let collectionName: String
    
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 5)
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(manuscripts) { manuscript in
                    NavigationLink(destination: ManuscriptDetailView(manuscript: manuscript, collectionName: collectionName)) {
                        ManuscriptCardView(manuscript: manuscript)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, AppDimensions.horizontalPadding)
            .padding(.bottom, 40)
        }
    }
}

#Preview {
    NavigationStack {
        ManuscriptGridView(
            manuscripts: Manuscript.loadManuscripts(for: ManuscriptCollection.sampleCollections[0]),
            collectionName: "Felix Felicianus"
        )
        .background(AppColors.pageBackground)
    }
}


