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
    @State private var isGridView: Bool = true
    @State private var sortOption: SortOption = .nameAsc
    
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
        
        // Sort by selected option
        switch sortOption {
        case .nameAsc:
            result.sort { $0.filename.lowercased() < $1.filename.lowercased() }
        case .nameDesc:
            result.sort { $0.filename.lowercased() > $1.filename.lowercased() }
        case .dateAsc:
            result.sort { $0.filename < $1.filename } // Can be enhanced with actual date
        case .dateDesc:
            result.sort { $0.filename > $1.filename } // Can be enhanced with actual date
        case .statusPending:
            result.sort { statusOrder($0.status) < statusOrder($1.status) }
        case .statusCompleted:
            result.sort { statusOrder($0.status) > statusOrder($1.status) }
        }
        
        return result
    }
    
    // Helper function to get sort order for status
    private func statusOrder(_ status: ManuscriptStatus) -> Int {
        switch status {
        case .pending: return 0
        case .inProgress: return 1
        case .done: return 2
        }
    }
    
    var stats: (total: Int, pending: Int, inProgress: Int, completed: Int) {
        Manuscript.stats(from: manuscripts)
    }
    

    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(spacing: 0) {
                // Header
                CollectionDetailHeaderView(
                    collection: collection,
                    onBack: { dismiss() },
                    isGridView: $isGridView,
                    sortOption: $sortOption
                )
                
                // Filter bar
                StatsFilterBarView(
                    selectedFilter: $selectedFilter,
                    searchText: $searchText,
                    stats: stats
                )
                
                // Manuscript grid or list
                ManuscriptGridView(
                    manuscripts: filteredManuscripts,
                    collectionName: collection.name,
                    collectionFolderName: collection.folderName,
                    isGridView: isGridView
                )
            }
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
