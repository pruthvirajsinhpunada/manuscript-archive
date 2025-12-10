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
    @State private var showAddCollection = false
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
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
                
                // Floating Add Button
                Button(action: { showAddCollection = true }) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [AppColors.purpleAccent, AppColors.tealAccent],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 60, height: 60)
                            .shadow(color: AppColors.purpleAccent.opacity(0.4), radius: 12, x: 0, y: 6)
                        
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .semibold))
                            .foregroundColor(.white)
                    }
                }
                .padding(.trailing, 24)
                .padding(.bottom, 24)
            }
            .background(AppColors.pageBackground)
            .ignoresSafeArea(edges: .top)
            .navigationBarHidden(true)
            .onAppear {
                // Refresh activities when view appears
                activities = Activity.loadActivities()
            }
            .navigationDestination(isPresented: $showAddCollection) {
                AddCollectionView()
            }
        }
    }
}

#Preview {
    HomeView()
}

