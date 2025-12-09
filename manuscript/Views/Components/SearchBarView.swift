//
//  SearchBarView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct SearchBarView: View {
    @Binding var searchText: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 18))
                .foregroundColor(AppColors.secondaryText)
            
            TextField("Search manuscripts, collections, or annotations...", text: $searchText)
                .font(.system(size: 16))
                .foregroundColor(AppColors.primaryText)
        }
        .padding(.horizontal, 16)
        .frame(height: AppDimensions.searchBarHeight)
        .background(AppColors.searchBackground)
        .cornerRadius(AppDimensions.cardCornerRadius)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
        .padding(.horizontal, AppDimensions.horizontalPadding)
    }
}

#Preview {
    SearchBarView(searchText: .constant(""))
        .padding(.vertical)
        .background(AppColors.pageBackground)
}
