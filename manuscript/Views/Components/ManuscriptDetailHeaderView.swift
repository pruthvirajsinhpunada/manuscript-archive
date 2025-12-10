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
    let onBack: () -> Void
    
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
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .padding(.top, 44)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.18, green: 0.10, blue: 0.35),
                    Color(red: 0.12, green: 0.15, blue: 0.40),
                    Color(red: 0.08, green: 0.12, blue: 0.28)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}

#Preview {
    ManuscriptDetailHeaderView(
        collectionName: "Codex Sinaiticus",
        manuscriptFilename: "manuscript_2_0003.tif",
        onBack: {}
    )
}
