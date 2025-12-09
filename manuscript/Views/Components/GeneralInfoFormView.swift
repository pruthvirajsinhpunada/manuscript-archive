//
//  GeneralInfoFormView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct FormTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var isRequired: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                Text(label)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.primaryText)
                
                if isRequired {
                    Text("*")
                        .foregroundColor(.red)
                }
            }
            
            TextField(placeholder, text: $text)
                .font(.system(size: 15))
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(Color.white)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
        }
    }
}

struct GeneralInfoFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Section header
            Text("General Information")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            // Form fields
            VStack(spacing: 16) {
                FormTextField(
                    label: "Title",
                    placeholder: "Enter manuscript title...",
                    text: $annotation.title,
                    isRequired: true
                )
                
                FormTextField(
                    label: "Author",
                    placeholder: "Author name (if known)...",
                    text: $annotation.author
                )
                
                FormTextField(
                    label: "Scribe",
                    placeholder: "Scribe name (if known)...",
                    text: $annotation.scribe
                )
                
                FormTextField(
                    label: "Date Written",
                    placeholder: "Estimated date or period...",
                    text: $annotation.dateWritten
                )
            }
        }
    }
}

struct PhysicalFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Physical Properties")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            VStack(spacing: 16) {
                FormTextField(label: "Material", placeholder: "e.g., Parchment, Papyrus...", text: $annotation.material)
                FormTextField(label: "Dimensions", placeholder: "Width x Height in mm...", text: $annotation.dimensions)
                FormTextField(label: "Condition", placeholder: "Conservation state...", text: $annotation.condition)
            }
        }
    }
}

struct ScriptFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Script Information")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            VStack(spacing: 16) {
                FormTextField(label: "Script Type", placeholder: "e.g., Uncial, Minuscule...", text: $annotation.scriptType)
                FormTextField(label: "Language", placeholder: "e.g., Greek, Latin...", text: $annotation.language)
                FormTextField(label: "Ink Color", placeholder: "e.g., Brown, Black...", text: $annotation.inkColor)
            }
        }
    }
}

struct ContentFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Content Description")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            VStack(spacing: 16) {
                FormTextField(label: "Content Type", placeholder: "e.g., Biblical, Legal...", text: $annotation.contentType)
                FormTextField(label: "Summary", placeholder: "Brief description of content...", text: $annotation.summary)
            }
        }
    }
}

struct VisualFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Visual Elements")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            VStack(spacing: 16) {
                FormTextField(label: "Illustrations", placeholder: "Describe any illustrations...", text: $annotation.illustrations)
                FormTextField(label: "Decorations", placeholder: "Describe decorative elements...", text: $annotation.decorations)
            }
        }
    }
}

#Preview {
    GeneralInfoFormView(annotation: .constant(Annotation()))
        .padding()
        .background(AppColors.pageBackground)
}
