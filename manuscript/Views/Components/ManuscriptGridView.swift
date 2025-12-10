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
    let collectionFolderName: String  // For XML-based autofill
    var isGridView: Bool = true
    
    private let gridColumns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 5)
    
    var body: some View {
        ScrollView {
            if isGridView {
                // Grid View
                LazyVGrid(columns: gridColumns, spacing: 20) {
                    ForEach(manuscripts) { manuscript in
                        NavigationLink(destination: ManuscriptDetailView(
                            manuscript: manuscript,
                            collectionName: collectionName,
                            collectionFolderName: collectionFolderName
                        )) {
                            ManuscriptCardView(manuscript: manuscript)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal, AppDimensions.horizontalPadding)
                .padding(.bottom, 40)
            } else {
                // List View
                LazyVStack(spacing: 12) {
                    ForEach(manuscripts) { manuscript in
                        NavigationLink(destination: ManuscriptDetailView(
                            manuscript: manuscript,
                            collectionName: collectionName,
                            collectionFolderName: collectionFolderName
                        )) {
                            ManuscriptListRowView(manuscript: manuscript)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal, AppDimensions.horizontalPadding)
                .padding(.bottom, 40)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: isGridView)
    }
}

// MARK: - List Row View
struct ManuscriptListRowView: View {
    let manuscript: Manuscript
    
    var body: some View {
        HStack(spacing: 16) {
            // Thumbnail
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.55, green: 0.50, blue: 0.45),
                                Color(red: 0.45, green: 0.40, blue: 0.35)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 60, height: 75)
                
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 22))
                    .foregroundColor(.white.opacity(0.5))
            }
            
            // Info
            VStack(alignment: .leading, spacing: 6) {
                Text(manuscript.filename)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(AppColors.primaryText)
                    .lineLimit(1)
                
                // Status badge
                HStack(spacing: 6) {
                    Circle()
                        .fill(statusColor)
                        .frame(width: 8, height: 8)
                    Text(statusText)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(statusColor)
                }
            }
            
            Spacer()
            
            // Arrow
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(AppColors.secondaryText)
        }
        .padding(14)
        .background(AppColors.cardBackground)
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.black.opacity(0.06), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }
    
    private var statusColor: Color {
        switch manuscript.status {
        case .pending: return .gray
        case .inProgress: return AppColors.orangeAccent
        case .done: return AppColors.greenProgress
        }
    }
    
    private var statusText: String {
        switch manuscript.status {
        case .pending: return "Pending"
        case .inProgress: return "In Progress"
        case .done: return "Completed"
        }
    }
}

#Preview {
    NavigationStack {
        VStack {
            ManuscriptGridView(
                manuscripts: Manuscript.loadManuscripts(for: ManuscriptCollection.sampleCollections[0]),
                collectionName: "Felix Felicianus",
                collectionFolderName: ManuscriptCollection.sampleCollections[0].folderName,
                isGridView: true
            )
        }
        .background(AppColors.pageBackground)
    }
}

