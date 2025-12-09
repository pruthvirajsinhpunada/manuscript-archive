//
//  ManuscriptCardView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct ManuscriptCardView: View {
    let manuscript: Manuscript
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Image with annotation icon
            ZStack(alignment: .topTrailing) {
                // Actual image or placeholder
                Group {
                    if let imagePath = manuscript.imagePath,
                       let uiImage = UIImage(contentsOfFile: imagePath) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } else {
                        // Placeholder gradient
                        LinearGradient(
                            colors: [
                                Color(red: 0.55, green: 0.50, blue: 0.45),
                                Color(red: 0.45, green: 0.40, blue: 0.35)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .overlay(
                            Image(systemName: "doc.text.fill")
                                .font(.system(size: 30))
                                .foregroundColor(.white.opacity(0.3))
                        )
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .frame(height: 160)
                .clipped()
                .background(Color.gray.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                // Annotation icon
                Circle()
                    .fill(manuscript.status == .done ? AppColors.greenProgress : Color.white)
                    .frame(width: 28, height: 28)
                    .overlay(
                        Image(systemName: manuscript.status == .done ? "checkmark" : "circle")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(manuscript.status == .done ? .white : Color.gray.opacity(0.5))
                    )
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
                    .padding(10)
            }
            .frame(height: 160)
            
            // Filename
            Text(manuscript.filename)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(AppColors.primaryText)
                .lineLimit(1)
            
            // Status indicator
            HStack(spacing: 6) {
                Circle()
                    .fill(manuscript.status.color)
                    .frame(width: 8, height: 8)
                
                Text(manuscript.status.rawValue)
                    .font(.system(size: 12))
                    .foregroundColor(AppColors.secondaryText)
            }
        }
    }
}

#Preview {
    HStack(spacing: 16) {
        ManuscriptCardView(manuscript: Manuscript(id: UUID(), filename: "manuscript_1_0001.tif", imageName: "test", status: .pending))
        ManuscriptCardView(manuscript: Manuscript(id: UUID(), filename: "manuscript_1_0002.tif", imageName: "test", status: .done))
        ManuscriptCardView(manuscript: Manuscript(id: UUID(), filename: "manuscript_1_0003.tif", imageName: "test", status: .inProgress))
    }
    .padding()
    .frame(maxWidth: 600)
    .background(AppColors.pageBackground)
}
