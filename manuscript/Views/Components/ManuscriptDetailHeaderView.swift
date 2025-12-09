//
//  ManuscriptDetailHeaderView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct ManuscriptDetailHeaderView: View {
    let collectionName: String
    let manuscriptFilename: String
    let status: AnnotationStatus
    let onBack: () -> Void
    let onSaveDraft: () -> Void
    let onSubmitReview: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            // Back button
            Button(action: onBack) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 14, weight: .semibold))
                    Text("Back")
                        .font(.system(size: 15, weight: .medium))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.3))
                .cornerRadius(10)
            }
            
            // Breadcrumb
            VStack(alignment: .leading, spacing: 2) {
                Text(collectionName)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.7))
                
                Text(manuscriptFilename)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
            }
            
            Spacer()
            
            // Status badge
            HStack(spacing: 6) {
                Image(systemName: "doc.text")
                    .font(.system(size: 12))
                Text(status.rawValue)
                    .font(.system(size: 13, weight: .medium))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(status.color)
            .cornerRadius(8)
            
            // Save Draft button
            Button(action: onSaveDraft) {
                Text("Save Draft")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.gray.opacity(0.6))
                    .cornerRadius(10)
            }
            
            // Submit for Review button
            Button(action: onSubmitReview) {
                Text("Submit for Review")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(AppColors.greenProgress)
                    .cornerRadius(10)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(AppColors.headerBackground)
    }
}

#Preview {
    ManuscriptDetailHeaderView(
        collectionName: "Codex Sinaiticus",
        manuscriptFilename: "manuscript_2_0003.tif",
        status: .draft,
        onBack: {},
        onSaveDraft: {},
        onSubmitReview: {}
    )
}
