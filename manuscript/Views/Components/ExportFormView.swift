//
//  ExportFormView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 10/12/25.
//

import SwiftUI

enum ExportFormat: String, CaseIterable {
    case pdf = "PDF"
    case xml = "XML"
    case teiMs = "TEI MS"
    
    var icon: String {
        switch self {
        case .pdf: return "doc.fill"
        case .xml: return "chevron.left.forwardslash.chevron.right"
        case .teiMs: return "doc.text.fill"
        }
    }
    
    var description: String {
        switch self {
        case .pdf: return "Portable Document Format - Best for sharing and printing"
        case .xml: return "Extensible Markup Language - Standard data format"
        case .teiMs: return "Text Encoding Initiative for Manuscripts - Scholarly standard"
        }
    }
    
    var fileExtension: String {
        switch self {
        case .pdf: return ".pdf"
        case .xml: return ".xml"
        case .teiMs: return "_tei.xml"
        }
    }
}

struct ExportFormView: View {
    let annotation: Annotation
    let manuscriptFilename: String
    let onDismiss: () -> Void
    
    @State private var selectedFormats: Set<ExportFormat> = []
    @State private var isExporting = false
    @State private var exportComplete = false
    @State private var includeImage = true
    @State private var includeMetadata = true
    @State private var exportedFiles: [URL] = []
    @State private var showShareSheet = false
    @State private var errorMessage: String?
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            headerView
            
            ScrollView {
                VStack(spacing: 24) {
                    // Success icon
                    successBanner
                    
                    // Export formats selection
                    formatSelectionSection
                    
                    // Options
                    optionsSection
                    
                    // Export button
                    exportButton
                    
                    // Error message
                    if let error = errorMessage {
                        Text(error)
                            .font(.system(size: 14))
                            .foregroundColor(.red)
                            .padding()
                    }
                    
                    Spacer().frame(height: 40)
                }
                .padding(24)
            }
        }
        .background(AppColors.pageBackground)
        .sheet(isPresented: $showShareSheet) {
            if !exportedFiles.isEmpty {
                ShareSheet(items: exportedFiles)
            }
        }
    }
    
    // MARK: - Header
    private var headerView: some View {
        HStack {
            Text("Export Annotation")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            Spacer()
            
            Button(action: onDismiss) {
                Image(systemName: "xmark")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(AppColors.secondaryText)
                    .frame(width: 36, height: 36)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(18)
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        .background(AppColors.cardBackground)
    }
    
    // MARK: - Success Banner
    private var successBanner: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(AppColors.greenProgress.opacity(0.15))
                    .frame(width: 80, height: 80)
                
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 44))
                    .foregroundColor(AppColors.greenProgress)
            }
            
            Text("Annotation Complete!")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            Text("Select export format(s) for your manuscript annotation")
                .font(.system(size: 15))
                .foregroundColor(AppColors.secondaryText)
                .multilineTextAlignment(.center)
            
            // Manuscript info
            HStack(spacing: 8) {
                Image(systemName: "doc.text")
                    .foregroundColor(AppColors.purpleAccent)
                Text(manuscriptFilename)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.primaryText)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(AppColors.cardBackground)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray.opacity(0.15), lineWidth: 1)
            )
        }
        .padding(.top, 8)
    }
    
    // MARK: - Format Selection
    private var formatSelectionSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Export Formats")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
            
            VStack(spacing: 12) {
                ForEach(ExportFormat.allCases, id: \.self) { format in
                    formatCard(format: format)
                }
            }
        }
    }
    
    private func formatCard(format: ExportFormat) -> some View {
        let isSelected = selectedFormats.contains(format)
        
        return Button(action: {
            if isSelected {
                selectedFormats.remove(format)
            } else {
                selectedFormats.insert(format)
            }
        }) {
            HStack(spacing: 16) {
                // Checkbox
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(isSelected ? AppColors.purpleAccent : Color.gray.opacity(0.3), lineWidth: 2)
                        .frame(width: 24, height: 24)
                    
                    if isSelected {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(AppColors.purpleAccent)
                            .frame(width: 24, height: 24)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
                
                // Icon
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(isSelected ? AppColors.purpleAccent.opacity(0.15) : Color.gray.opacity(0.1))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: format.icon)
                        .font(.system(size: 18))
                        .foregroundColor(isSelected ? AppColors.purpleAccent : AppColors.secondaryText)
                }
                
                // Text
                VStack(alignment: .leading, spacing: 4) {
                    Text(format.rawValue)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                    
                    Text(format.description)
                        .font(.system(size: 12))
                        .foregroundColor(AppColors.secondaryText)
                        .lineLimit(2)
                }
                
                Spacer()
            }
            .padding(16)
            .background(AppColors.cardBackground)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? AppColors.purpleAccent : Color.gray.opacity(0.15), lineWidth: isSelected ? 2 : 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    // MARK: - Options Section
    private var optionsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Include in Export")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
            
            VStack(spacing: 12) {
                optionToggle(title: "Manuscript Image", subtitle: "Include original manuscript image", isOn: $includeImage)
                optionToggle(title: "Metadata", subtitle: "Include collection and file metadata", isOn: $includeMetadata)
            }
        }
    }
    
    private func optionToggle(title: String, subtitle: String, isOn: Binding<Bool>) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(AppColors.primaryText)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(AppColors.secondaryText)
            }
            
            Spacer()
            
            Toggle("", isOn: isOn)
                .labelsHidden()
                .tint(AppColors.purpleAccent)
        }
        .padding(16)
        .background(AppColors.cardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }
    
    // MARK: - Export Button
    private var exportButton: some View {
        VStack(spacing: 12) {
            Button(action: performExport) {
                HStack(spacing: 10) {
                    if isExporting {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else if exportComplete {
                        Image(systemName: "checkmark.circle.fill")
                    } else {
                        Image(systemName: "square.and.arrow.up")
                    }
                    
                    Text(isExporting ? "Exporting..." : (exportComplete ? "Exported Successfully!" : "Export \(selectedFormats.count) Format\(selectedFormats.count == 1 ? "" : "s")"))
                        .font(.system(size: 17, weight: .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    LinearGradient(
                        colors: exportComplete
                            ? [AppColors.greenProgress, AppColors.greenProgress.opacity(0.8)]
                            : [AppColors.purpleAccent, AppColors.tealAccent],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(14)
                .shadow(color: (exportComplete ? AppColors.greenProgress : AppColors.purpleAccent).opacity(0.3), radius: 10, x: 0, y: 5)
            }
            .disabled(selectedFormats.isEmpty || isExporting)
            .opacity(selectedFormats.isEmpty ? 0.6 : 1)
            
            if exportComplete {
                // Share button
                Button(action: { showShareSheet = true }) {
                    HStack(spacing: 8) {
                        Image(systemName: "square.and.arrow.up")
                        Text("Share Files")
                    }
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(AppColors.purpleAccent)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(AppColors.cardBackground)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(AppColors.purpleAccent, lineWidth: 1)
                    )
                }
                
                // Done button
                Button(action: onDismiss) {
                    Text("Done")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.primaryText)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(AppColors.cardBackground)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                        )
                }
            }
        }
    }
    
    // MARK: - Export Function
    private func performExport() {
        isExporting = true
        errorMessage = nil
        
        Task {
            do {
                let files = try await ExportService.shared.exportAnnotation(
                    annotation: annotation,
                    manuscriptFilename: manuscriptFilename,
                    formats: selectedFormats,
                    includeImage: includeImage,
                    includeMetadata: includeMetadata
                )
                
                await MainActor.run {
                    exportedFiles = files
                    withAnimation {
                        isExporting = false
                        exportComplete = true
                    }
                }
            } catch {
                await MainActor.run {
                    isExporting = false
                    errorMessage = "Export failed: \(error.localizedDescription)"
                }
            }
        }
    }
}

// MARK: - Share Sheet
struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    ExportFormView(
        annotation: Annotation(),
        manuscriptFilename: "manuscript_001.tif",
        onDismiss: {}
    )
}

