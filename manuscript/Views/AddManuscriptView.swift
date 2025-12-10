//
//  AddManuscriptView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 10/12/25.
//

import SwiftUI
import PhotosUI

struct AddManuscriptView: View {
    let collectionName: String
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedImage: UIImage?
    @State private var showImagePicker = false
    @State private var showCamera = false
    @State private var manuscriptName = ""
    @State private var showSourcePicker = false
    @State private var isSaving = false
    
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
                        // Image picker area
                        imagePickerArea
                            .padding(.top, 24)
                        
                        // Manuscript name field
                        nameField
                        
                        // Save button
                        saveButton
                            .padding(.top, 16)
                        
                        Spacer()
                    }
                    .padding(.horizontal, AppDimensions.horizontalPadding)
                }
            }
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(image: $selectedImage, sourceType: .photoLibrary)
        }
        .sheet(isPresented: $showCamera) {
            ImagePicker(image: $selectedImage, sourceType: .camera)
        }
        .confirmationDialog("Select Image Source", isPresented: $showSourcePicker) {
            Button("Camera") {
                showCamera = true
            }
            Button("Photo Library") {
                showImagePicker = true
            }
            Button("Cancel", role: .cancel) {}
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
                
                Text("Add Manuscript")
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
    
    // MARK: - Image Picker Area
    private var imagePickerArea: some View {
        VStack(spacing: 16) {
            Text("Manuscript Image")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Button(action: { showSourcePicker = true }) {
                ZStack {
                    if let image = selectedImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 300)
                            .clipped()
                            .cornerRadius(16)
                    } else {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(AppColors.cardBackground)
                            .frame(height: 300)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(
                                        style: StrokeStyle(lineWidth: 2, dash: [8])
                                    )
                                    .foregroundColor(AppColors.purpleAccent.opacity(0.5))
                            )
                            .overlay(
                                VStack(spacing: 16) {
                                    ZStack {
                                        Circle()
                                            .fill(AppColors.purpleAccent.opacity(0.15))
                                            .frame(width: 70, height: 70)
                                        
                                        Image(systemName: "photo.badge.plus")
                                            .font(.system(size: 28))
                                            .foregroundColor(AppColors.purpleAccent)
                                    }
                                    
                                    Text("Tap to select an image")
                                        .font(.system(size: 16, weight: .medium))
                                        .foregroundColor(AppColors.secondaryText)
                                    
                                    Text("From camera or photo library")
                                        .font(.system(size: 13))
                                        .foregroundColor(AppColors.secondaryText.opacity(0.7))
                                }
                            )
                    }
                }
            }
            .buttonStyle(PlainButtonStyle())
            
            if selectedImage != nil {
                Button(action: { showSourcePicker = true }) {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.triangle.2.circlepath")
                        Text("Change Image")
                    }
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.purpleAccent)
                }
            }
        }
    }
    
    // MARK: - Name Field
    private var nameField: some View {
        VStack(spacing: 12) {
            Text("Manuscript Name")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            TextField("Enter manuscript name", text: $manuscriptName)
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
    
    // MARK: - Save Button
    private var saveButton: some View {
        Button(action: saveManuscript) {
            HStack(spacing: 10) {
                if isSaving {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                } else {
                    Image(systemName: "arrow.down.doc.fill")
                }
                Text(isSaving ? "Saving..." : "Save Manuscript")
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
        .disabled(selectedImage == nil || manuscriptName.isEmpty || isSaving)
        .opacity(selectedImage == nil || manuscriptName.isEmpty ? 0.6 : 1)
    }
    
    // MARK: - Save Function
    private func saveManuscript() {
        guard let image = selectedImage, !manuscriptName.isEmpty else { return }
        
        isSaving = true
        
        // Simulate save operation
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            // In a real app, you would save the image to the collection folder
            // For now, just dismiss
            isSaving = false
            dismiss()
        }
    }
}

// MARK: - Image Picker
struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    let sourceType: UIImagePickerController.SourceType
    @Environment(\.dismiss) private var dismiss
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = sourceType
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePicker
        
        init(_ parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.image = image
            }
            parent.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

#Preview {
    NavigationStack {
        AddManuscriptView(collectionName: "Felix Felicianus")
    }
}
