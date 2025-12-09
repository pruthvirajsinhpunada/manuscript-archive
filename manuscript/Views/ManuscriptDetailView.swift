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
    @Environment(\.dismiss) private var dismiss
    
    @State private var annotation = Annotation()
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            ManuscriptDetailHeaderView(
                collectionName: collectionName,
                manuscriptFilename: manuscript.filename,
                status: annotation.status,
                onBack: { dismiss() },
                onSaveDraft: { saveDraft() },
                onSubmitReview: { submitForReview() }
            )
            
            // Split view: Image viewer + Form
            GeometryReader { geometry in
                HStack(spacing: 0) {
                    // Left panel - Image viewer
                    ImageViewerView(imagePath: manuscript.imagePath)
                        .frame(width: geometry.size.width * 0.55)
                    
                    // Right panel - Annotation form
                    AnnotationFormView(annotation: $annotation)
                        .frame(width: geometry.size.width * 0.45)
                        .background(Color.white)
                }
            }
        }
        .navigationBarHidden(true)
        .ignoresSafeArea(edges: .top)
        .onAppear {
            // Automatically transition to In Progress when user opens annotation form
            if manuscript.status == .pending {
                AnnotationStorage.shared.saveStatus(.inProgress, for: manuscript.filename)
            }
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
            collectionName: "Codex Sinaiticus"
        )
    }
}
