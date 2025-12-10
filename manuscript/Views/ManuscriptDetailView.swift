//
//  ManuscriptDetailView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct ManuscriptDetailView: View {
    let manuscript: Manuscript
    let collectionName: String
    let collectionFolderName: String  // For XML-based autofill
    @Environment(\.dismiss) private var dismiss
    
    @State private var annotation = Annotation()
    @State private var showAIChat = false
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(spacing: 0) {
                // Header
                ManuscriptDetailHeaderView(
                    collectionName: collectionName,
                    manuscriptFilename: manuscript.filename,
                    onBack: { dismiss() }
                )
                
                // Split view: Image viewer + Form
                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        // Left panel - Image viewer
                        ImageViewerView(imagePath: manuscript.imagePath)
                            .frame(width: geometry.size.width * 0.55)
                        
                        // Right panel - Annotation form
                        AnnotationFormView(
                            annotation: $annotation,
                            manuscriptFilename: manuscript.filename,
                            collectionFolderName: collectionFolderName
                        )
                            .frame(width: geometry.size.width * 0.45)
                            .background(Color.white)
                    }
                }
            }
            
            // AI Chat Floating Button
            Button(action: { showAIChat = true }) {
                HStack(spacing: 8) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 18, weight: .semibold))
                    Text("AI")
                        .font(.system(size: 16, weight: .bold))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .background(
                    LinearGradient(
                        colors: [AppColors.purpleAccent, AppColors.tealAccent],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(25)
                .shadow(color: AppColors.purpleAccent.opacity(0.4), radius: 12, x: 0, y: 6)
            }
            .padding(.trailing, 24)
            .padding(.bottom, 24)
        }
        .navigationBarHidden(true)
        .ignoresSafeArea(edges: .top)
        .onAppear {
            // Automatically transition to In Progress when user opens annotation form
            if manuscript.status == .pending {
                AnnotationStorage.shared.saveStatus(.inProgress, for: manuscript.filename)
            }
        }
        .sheet(isPresented: $showAIChat) {
            AIChatView(
                manuscriptContext: "Collection: \(collectionName), Manuscript: \(manuscript.filename)",
                collectionName: collectionName,
                onDismiss: { showAIChat = false }
            )
            .presentationDetents([.large, .medium])
        }
    }
    
    private func saveDraft() {
        annotation.status = .draft
        // Keep status as In Progress when saving draft
        AnnotationStorage.shared.saveStatus(.inProgress, for: manuscript.filename)
        // Log activity
        AnnotationStorage.shared.logActivity(type: .draftSaved, manuscriptFilename: manuscript.filename)
        // TODO: Save annotation data to persistent storage
        dismiss()
    }
    
    private func submitForReview() {
        annotation.status = .inReview
        // Mark as Done when annotation is submitted
        AnnotationStorage.shared.saveStatus(.done, for: manuscript.filename)
        // Log activity
        AnnotationStorage.shared.logActivity(type: .annotationCompleted, manuscriptFilename: manuscript.filename)
        // TODO: Submit annotation to backend
        dismiss()
    }
}

#Preview {
    NavigationStack {
        ManuscriptDetailView(
            manuscript: Manuscript(
                id: UUID(),
                filename: "manuscript_2_0003.tif",
                imageName: "test",
                status: .pending
            ),
            collectionName: "Codex Sinaiticus",
            collectionFolderName: "Brescia_Manoscritti_ms.C_II.14"
        )
    }
}

