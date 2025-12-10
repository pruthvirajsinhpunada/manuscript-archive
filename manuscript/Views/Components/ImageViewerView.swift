//
//  ImageViewerView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct ImageViewerView: View {
    let imagePath: String?
    var onAITap: (() -> Void)? = nil  // Callback for AI button
    
    @State private var scale: CGFloat = 1.0
    @State private var lastScale: CGFloat = 1.0
    @State private var offset: CGSize = .zero
    @State private var lastOffset: CGSize = .zero
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Dark background
                Color(red: 0.12, green: 0.12, blue: 0.12)
                
                VStack(spacing: 0) {
                    // Hint text
                    Text("Pinch to zoom | Double-tap to reset")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.5))
                        .padding(.top, 16)
                        .padding(.bottom, 12)
                    
                    // Image container
                    ZStack {
                        // Real image or placeholder
                        Group {
                            if let path = imagePath,
                               let uiImage = UIImage(contentsOfFile: path) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFit()
                            } else {
                                // Placeholder
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                Color(red: 0.45, green: 0.40, blue: 0.35),
                                                Color(red: 0.35, green: 0.30, blue: 0.25)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .overlay(
                                        Image(systemName: "doc.text.fill")
                                            .font(.system(size: 60))
                                            .foregroundColor(.white.opacity(0.3))
                                    )
                                    .aspectRatio(0.75, contentMode: .fit)
                            }
                        }
                        .scaleEffect(scale)
                        .offset(offset)
                        .gesture(
                            MagnificationGesture()
                                .onChanged { value in
                                    let delta = value / lastScale
                                    lastScale = value
                                    scale = min(max(scale * delta, 0.5), 4.0)
                                }
                                .onEnded { _ in
                                    lastScale = 1.0
                                }
                        )
                        .gesture(
                            DragGesture()
                                .onChanged { value in
                                    offset = CGSize(
                                        width: lastOffset.width + value.translation.width,
                                        height: lastOffset.height + value.translation.height
                                    )
                                }
                                .onEnded { _ in
                                    lastOffset = offset
                                }
                        )
                        .onTapGesture(count: 2) {
                            withAnimation(.spring()) {
                                scale = 1.0
                                offset = .zero
                                lastOffset = .zero
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .clipped()
                    
                    // Bottom toolbar
                    toolbarView
                        .padding(.bottom, 20)
                }
            }
        }
    }
    
    private var toolbarView: some View {
        HStack(spacing: 8) {
            // Zoom out
            toolbarButton(icon: "minus") {
                withAnimation {
                    scale = max(scale - 0.25, 0.5)
                }
            }
            
            // Fit to screen
            toolbarButton(icon: "arrow.up.left.and.arrow.down.right") {
                withAnimation(.spring()) {
                    scale = 1.0
                    offset = .zero
                    lastOffset = .zero
                }
            }
            
            // Zoom in
            toolbarButton(icon: "plus") {
                withAnimation {
                    scale = min(scale + 0.25, 4.0)
                }
            }
            
            // Divider
            Rectangle()
                .fill(Color.white.opacity(0.3))
                .frame(width: 1, height: 28)
                .padding(.horizontal, 8)
            
            // DigiScript AI Button
            if let onAITap = onAITap {
                Button(action: onAITap) {
                    HStack(spacing: 6) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 14, weight: .semibold))
                        Text("DigiScript AI")
                            .font(.system(size: 13, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(red: 0.55, green: 0.35, blue: 0.85),
                                Color(red: 0.30, green: 0.70, blue: 0.75)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(8)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color.black.opacity(0.5))
        .cornerRadius(12)
    }
    
    private func toolbarButton(icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Color.white.opacity(0.15))
                .cornerRadius(8)
        }
    }
}

#Preview {
    ImageViewerView(imagePath: nil)
        .frame(width: 500, height: 600)
}

