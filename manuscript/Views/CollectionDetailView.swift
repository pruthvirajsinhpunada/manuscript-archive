//
//  CollectionDetailView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct CollectionDetailView: View {
    let collection: ManuscriptCollection
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedFilter: FilterOption = .total
    @State private var searchText: String = ""
    @State private var manuscripts: [Manuscript] = []
    
    var filteredManuscripts: [Manuscript] {
        var result = manuscripts
        
        // Filter by status
        switch selectedFilter {
        case .total:
            break
        case .pending:
            result = result.filter { $0.status == .pending }
        case .inProgress:
            result = result.filter { $0.status == .inProgress }
        case .completed:
            result = result.filter { $0.status == .done }
        }
        
        // Filter by search text
        if !searchText.isEmpty {
            result = result.filter { $0.filename.lowercased().contains(searchText.lowercased()) }
        }
        
        return result
    }
    
    var stats: (total: Int, pending: Int, inProgress: Int, completed: Int) {
        Manuscript.stats(from: manuscripts)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            CollectionDetailHeaderView(collection: collection) {
                dismiss()
            }
            
            // Filter bar
            StatsFilterBarView(
                selectedFilter: $selectedFilter,
                searchText: $searchText,
                stats: stats
            )
            
            // Manuscript grid
            ManuscriptGridView(manuscripts: filteredManuscripts, collectionName: collection.name)
        }
        .background(AppColors.pageBackground)
        .navigationBarHidden(true)
        .ignoresSafeArea(edges: .top)
        .onAppear {
            // Reload manuscripts to reflect any status changes
            manuscripts = Manuscript.loadManuscripts(for: collection)
        }
    }
}

#Preview {
    NavigationStack {
        CollectionDetailView(collection: ManuscriptCollection.sampleCollections[0])
    }
}
