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
    @State private var selectedTab: AnnotationTab = .general
    
    var body: some View {
        VStack(spacing: 0) {
            // Tab bar
            AnnotationTabBar(selectedTab: $selectedTab)
                .padding(.top, 16)
            
            Divider()
                .background(Color.gray.opacity(0.2))
            
            // Form content
            ScrollView {
                VStack(alignment: .leading) {
                    formContent
                        .padding(24)
                }
            }
        }
        .background(AppColors.pageBackground)
    }
    
    @ViewBuilder
    private var formContent: some View {
        switch selectedTab {
        case .general:
            GeneralInfoFormView(annotation: $annotation)
        case .physical:
            PhysicalFormView(annotation: $annotation)
        case .script:
            ScriptFormView(annotation: $annotation)
        case .content:
            ContentFormView(annotation: $annotation)
        case .visual:
            VisualFormView(annotation: $annotation)
        }
    }
}

#Preview {
    AnnotationFormView(annotation: .constant(Annotation()))
        .frame(width: 500, height: 600)
}
