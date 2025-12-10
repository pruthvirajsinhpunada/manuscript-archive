//
//  AnnotationFormView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct AnnotationTabBar: View {
    @Binding var selectedTab: AnnotationTab
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(AnnotationTab.allCases, id: \.self) { tab in
                tabButton(for: tab)
            }
        }
    }
    
    private func tabButton(for tab: AnnotationTab) -> some View {
        let isSelected = selectedTab == tab
        
        return Button(action: {
            selectedTab = tab
        }) {
            HStack(spacing: 6) {
                Image(systemName: tab.icon)
                    .font(.system(size: 14))
                Text(tab.rawValue)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isSelected ? AppColors.goldAccent : AppColors.secondaryText)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                VStack {
                    Spacer()
                    if isSelected {
                        Rectangle()
                            .fill(AppColors.goldAccent)
                            .frame(height: 3)
                    }
                }
            )
        }
    }
}

struct AnnotationFormView: View {
    @Binding var annotation: Annotation
    var manuscriptFilename: String = "manuscript.tif"
    var collectionFolderName: String = ""  // For XML-based autofill
    
    @State private var selectedTab: AnnotationTab = .esterna
    @State private var isAutoFilling = false
    @State private var showAutoFillSuccess = false
    @State private var showExportView = false
    
    // Get current page index based on tab
    private var currentPageIndex: Int {
        AnnotationTab.allCases.firstIndex(of: selectedTab) ?? 0
    }
    
    private var totalPages: Int {
        AnnotationTab.allCases.count
    }
    
    private var canGoBack: Bool {
        currentPageIndex > 0
    }
    
    private var canGoForward: Bool {
        currentPageIndex < totalPages - 1
    }
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Tab bar
                AnnotationTabBar(selectedTab: $selectedTab)
                    .padding(.top, 16)
                
                Divider()
                    .background(Color.gray.opacity(0.2))
                
                // AI Autofill Bar
                aiAutofillBar
                
                // Form content
                ScrollView {
                    VStack(alignment: .leading) {
                        formContent
                            .padding(24)
                    }
                }
                
                // Bottom Navigation Bar
                navigationBar
            }
            .background(AppColors.pageBackground)
            
            // Export View Overlay
            if showExportView {
                ExportFormView(
                    annotation: annotation,
                    manuscriptFilename: manuscriptFilename,
                    onDismiss: { showExportView = false }
                )
                .transition(.move(edge: .trailing))
            }
        }
    }
    
    // MARK: - AI Autofill Bar
    private var aiAutofillBar: some View {
        HStack(spacing: 16) {
            // Left side - Page indicator dots and text
            HStack(spacing: 8) {
                HStack(spacing: 4) {
                    ForEach(0..<totalPages, id: \.self) { index in
                        Circle()
                            .fill(index == currentPageIndex ? AppColors.purpleAccent : Color.gray.opacity(0.3))
                            .frame(width: 6, height: 6)
                    }
                }
                
                Text("Step \(currentPageIndex + 1)/\(totalPages)")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(AppColors.secondaryText)
            }
            
            Spacer()
            
            // Success indicator (compact)
            if showAutoFillSuccess {
                HStack(spacing: 4) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 12))
                        .foregroundColor(AppColors.greenProgress)
                    Text("Done!")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(AppColors.greenProgress)
                }
                .transition(.opacity)
            }
            
            // AI Autofill Button - Compact icon style
            Button(action: performAutoFill) {
                HStack(spacing: 6) {
                    if isAutoFilling {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .scaleEffect(0.7)
                            .frame(width: 16, height: 16)
                    } else {
                        Image(systemName: "sparkles")
                            .font(.system(size: 13, weight: .semibold))
                    }
                    Text(isAutoFilling ? "AI..." : "AI Fill")
                        .font(.system(size: 13, weight: .semibold))
                        .lineLimit(1)
                }
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(
                    LinearGradient(
                        colors: [AppColors.purpleAccent, AppColors.tealAccent],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(8)
            }
            .disabled(isAutoFilling)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
        .background(Color.gray.opacity(0.05))
    }
    
    // MARK: - Bottom Navigation Bar
    private var navigationBar: some View {
        HStack(spacing: 16) {
            // Previous Button - only show if can go back
            if canGoBack {
                Button(action: goToPreviousPage) {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .semibold))
                        Text("Esterna")
                            .font(.system(size: 15, weight: .medium))
                    }
                    .foregroundColor(AppColors.primaryText)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(AppColors.cardBackground)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                }
            }
            
            Spacer()
            
            // Next / Complete Button
            Button(action: handleNextOrComplete) {
                HStack(spacing: 6) {
                    Text(canGoForward ? "Interna" : "Complete")
                        .font(.system(size: 15, weight: .semibold))
                    Image(systemName: canGoForward ? "chevron.right" : "checkmark")
                        .font(.system(size: 14, weight: .semibold))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(
                    LinearGradient(
                        colors: canGoForward
                            ? [AppColors.purpleAccent, AppColors.tealAccent]
                            : [AppColors.greenProgress, AppColors.greenProgress.opacity(0.8)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(10)
                .shadow(color: (canGoForward ? AppColors.purpleAccent : AppColors.greenProgress).opacity(0.3), radius: 6, x: 0, y: 3)
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        .background(AppColors.cardBackground)
        .overlay(
            Rectangle()
                .fill(Color.gray.opacity(0.15))
                .frame(height: 1),
            alignment: .top
        )
    }
    
    // MARK: - Navigation Functions
    private func goToPreviousPage() {
        guard canGoBack else { return }
        withAnimation(.easeInOut(duration: 0.2)) {
            selectedTab = AnnotationTab.allCases[currentPageIndex - 1]
        }
    }
    
    private func goToNextPage() {
        guard canGoForward else { return }
        withAnimation(.easeInOut(duration: 0.2)) {
            selectedTab = AnnotationTab.allCases[currentPageIndex + 1]
        }
    }
    
    private func handleNextOrComplete() {
        if canGoForward {
            goToNextPage()
        } else {
            // Show export view when form is complete
            withAnimation(.easeInOut(duration: 0.3)) {
                showExportView = true
            }
        }
    }
    
    // MARK: - AI Autofill Function
    private func performAutoFill() {
        isAutoFilling = true
        showAutoFillSuccess = false
        
        // Perform autofill in background
        DispatchQueue.global(qos: .userInitiated).async {
            // Use the AutofillService to parse XML and fill the form
            var tempAnnotation = annotation
            let success = AutofillService.shared.autofillAnnotation(
                &tempAnnotation,
                forCollection: collectionFolderName
            )
            
            DispatchQueue.main.async {
                if success {
                    // Update the annotation with filled data
                    annotation = tempAnnotation
                    
                    withAnimation {
                        isAutoFilling = false
                        showAutoFillSuccess = true
                    }
                    
                    // Hide success message after 3 seconds
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                        withAnimation {
                            showAutoFillSuccess = false
                        }
                    }
                } else {
                    // Autofill failed
                    withAnimation {
                        isAutoFilling = false
                    }
                    print("⚠️ Autofill failed for collection: \(collectionFolderName)")
                }
            }
        }
    }
    
    @ViewBuilder
    private var formContent: some View {
        switch selectedTab {
        case .esterna:
            EsternaFormView(annotation: $annotation)
        case .interna:
            InternaFormView(annotation: $annotation)
        }
    }
}

#Preview {
    AnnotationFormView(annotation: .constant(Annotation()))
        .frame(width: 500, height: 700)
}
