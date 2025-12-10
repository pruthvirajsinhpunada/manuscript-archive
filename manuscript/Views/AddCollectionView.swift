//
//  AddCollectionView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 10/12/25.
//

import SwiftUI
import UniformTypeIdentifiers

struct AddCollectionView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var collectionName = ""
    @State private var collectionDescription = ""
    @State private var location = ""
    @State private var dateRange = ""
    @State private var selectedLanguages: Set<String> = []
    @State private var showFolderPicker = false
    @State private var selectedFolderURL: URL?
    @State private var isSaving = false
    
    let availableLanguages = ["Latin", "Italian", "Greek", "Hebrew", "Arabic", "French", "German", "Spanish"]
    
    var body: some View {
        ZStack {
            // Background
            AppColors.pageBackground
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                headerView
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Folder picker
                        folderPickerSection
                            .padding(.top, 24)
                        
                        // Collection name
                        textFieldSection(title: "Collection Name", placeholder: "Enter collection name", text: $collectionName)
                        
                        // Description
                        textAreaSection(title: "Description", placeholder: "Describe this collection...", text: $collectionDescription)
                        
                        // Location
                        textFieldSection(title: "Location", placeholder: "e.g., Biblioteca Queriniana, Brescia", text: $location)
                        
                        // Date Range
                        textFieldSection(title: "Date Range", placeholder: "e.g., 1490 - 1510", text: $dateRange)
                        
                        // Languages
                        languagesSection
                        
                        // Save button
                        saveButton
                            .padding(.top, 16)
                        
                        Spacer().frame(height: 40)
                    }
                    .padding(.horizontal, AppDimensions.horizontalPadding)
                }
            }
        }
        .navigationBarHidden(true)
        .fileImporter(
            isPresented: $showFolderPicker,
            allowedContentTypes: [.folder],
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                if let url = urls.first {
                    selectedFolderURL = url
                    if collectionName.isEmpty {
                        collectionName = url.lastPathComponent
                    }
                }
            case .failure(let error):
                print("Folder selection error: \(error)")
            }
        }
    }
    
    // MARK: - Header
    private var headerView: some View {
        ZStack {
            AppColors.headerBackground
            
            HStack {
                // Back button
                Button(action: { dismiss() }) {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                        Text("Cancel")
                            .font(.system(size: 17, weight: .medium))
                    }
                    .foregroundColor(AppColors.primaryText)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(Color.black.opacity(0.1))
                    .cornerRadius(10)
                }
                
                Spacer()
                
                Text("Add Collection")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.primaryText)
                
                Spacer()
                
                // Invisible spacer for balance
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                    Text("Cancel")
                }
                .opacity(0)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
            }
            .padding(.horizontal, AppDimensions.horizontalPadding)
        }
        .frame(height: 100)
    }
    
    // MARK: - Folder Picker Section
    private var folderPickerSection: some View {
        VStack(spacing: 12) {
            Text("Select Manuscript Folder")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Button(action: { showFolderPicker = true }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(AppColors.cardBackground)
                        .frame(height: 140)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(
                                    style: StrokeStyle(lineWidth: 2, dash: [8])
                                )
                                .foregroundColor(AppColors.purpleAccent.opacity(0.5))
                        )
                    
                    if let folderURL = selectedFolderURL {
                        VStack(spacing: 12) {
                            ZStack {
                                Circle()
                                    .fill(AppColors.greenProgress.opacity(0.15))
                                    .frame(width: 60, height: 60)
                                
                                Image(systemName: "checkmark.circle.fill")
                                    .font(.system(size: 28))
                                    .foregroundColor(AppColors.greenProgress)
                            }
                            
                            Text(folderURL.lastPathComponent)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(AppColors.primaryText)
                            
                            Text("Tap to change folder")
                                .font(.system(size: 12))
                                .foregroundColor(AppColors.secondaryText)
                        }
                    } else {
                        VStack(spacing: 12) {
                            ZStack {
                                Circle()
                                    .fill(AppColors.purpleAccent.opacity(0.15))
                                    .frame(width: 60, height: 60)
                                
                                Image(systemName: "folder.badge.plus")
                                    .font(.system(size: 26))
                                    .foregroundColor(AppColors.purpleAccent)
                            }
                            
                            Text("Tap to select folder")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(AppColors.secondaryText)
                            
                            Text("Choose a folder containing manuscript images")
                                .font(.system(size: 12))
                                .foregroundColor(AppColors.secondaryText.opacity(0.7))
                        }
                    }
                }
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
    
    // MARK: - Text Field Section
    private func textFieldSection(title: String, placeholder: String, text: Binding<String>) -> some View {
        VStack(spacing: 12) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            TextField(placeholder, text: text)
                .font(.system(size: 16))
                .foregroundColor(AppColors.primaryText)
                .padding(16)
                .background(AppColors.cardBackground)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.black.opacity(0.08), lineWidth: 1)
                )
        }
    }
    
    // MARK: - Text Area Section
    private func textAreaSection(title: String, placeholder: String, text: Binding<String>) -> some View {
        VStack(spacing: 12) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            ZStack(alignment: .topLeading) {
                TextEditor(text: text)
                    .font(.system(size: 16))
                    .foregroundColor(AppColors.primaryText)
                    .frame(height: 100)
                    .padding(12)
                    .scrollContentBackground(.hidden)
                    .background(AppColors.cardBackground)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.black.opacity(0.08), lineWidth: 1)
                    )
                
                if text.wrappedValue.isEmpty {
                    Text(placeholder)
                        .font(.system(size: 16))
                        .foregroundColor(AppColors.secondaryText.opacity(0.6))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 20)
                        .allowsHitTesting(false)
                }
            }
        }
    }
    
    // MARK: - Languages Section
    private var languagesSection: some View {
        VStack(spacing: 12) {
            Text("Languages")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 10) {
                ForEach(availableLanguages, id: \.self) { language in
                    Button(action: {
                        if selectedLanguages.contains(language) {
                            selectedLanguages.remove(language)
                        } else {
                            selectedLanguages.insert(language)
                        }
                    }) {
                        Text(language)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(selectedLanguages.contains(language) ? .white : AppColors.primaryText)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .frame(maxWidth: .infinity)
                            .background(
                                selectedLanguages.contains(language)
                                    ? AnyView(LinearGradient(colors: [AppColors.purpleAccent, AppColors.tealAccent], startPoint: .leading, endPoint: .trailing))
                                    : AnyView(AppColors.cardBackground)
                            )
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(selectedLanguages.contains(language) ? Color.clear : Color.black.opacity(0.08), lineWidth: 1)
                            )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
        }
    }
    
    // MARK: - Save Button
    private var saveButton: some View {
        Button(action: saveCollection) {
            HStack(spacing: 10) {
                if isSaving {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                } else {
                    Image(systemName: "folder.badge.plus")
                }
                Text(isSaving ? "Creating..." : "Create Collection")
                    .font(.system(size: 17, weight: .semibold))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                LinearGradient(
                    colors: [AppColors.purpleAccent, AppColors.tealAccent],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(14)
            .shadow(color: AppColors.purpleAccent.opacity(0.3), radius: 10, x: 0, y: 5)
        }
        .disabled(selectedFolderURL == nil || collectionName.isEmpty || isSaving)
        .opacity(selectedFolderURL == nil || collectionName.isEmpty ? 0.6 : 1)
    }
    
    // MARK: - Save Function
    private func saveCollection() {
        guard selectedFolderURL != nil, !collectionName.isEmpty else { return }
        
        isSaving = true
        
        // Simulate save operation
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            // In a real app, you would:
            // 1. Copy/link the folder to app's documents
            // 2. Create collection metadata
            // 3. Save to persistent storage
            isSaving = false
            dismiss()
        }
    }
}

#Preview {
    NavigationStack {
        AddCollectionView()
    }
}
