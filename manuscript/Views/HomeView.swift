//
//  HomeView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI


struct HomeView: View {
    @State private var searchText: String = ""
    @State private var activities: [Activity] = []
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 8) {
                        // Header section
                        HeaderView()
                        
                        // Main content
                        VStack(spacing: 24) {
                            // Stats cards
                            StatsCardsRow()
                                .padding(.top, 24)
                            
                            // Search bar
                            SearchBarView(searchText: $searchText)
                            
                            // Collections section
                            CollectionsSectionView(collections: ManuscriptCollection.sampleCollections, searchText: searchText)
                                .padding(.top, 8)
                            
                            // Recent activity section (only show if there are activities)
                            if !activities.isEmpty {
                                RecentActivitySectionView(activities: activities)
                                    .padding(.top, 8)
                            }
                            
                            // Bottom padding for safe area
                            Spacer()
                                .frame(height: 100)
                        }
                    }
            }
            .background(AppColors.pageBackground)
            .ignoresSafeArea(edges: .top)
            .navigationBarHidden(true)
            .onAppear {
                // Refresh activities when view appears
                activities = Activity.loadActivities()
            }
        }
    }
}

#Preview {
    HomeView()
}

