//
//  Theme.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

// MARK: - App Colors - Premium Light Theme
struct AppColors {
    // Header gradient colors - Soft light purple to blue
    static let headerGradientStart = Color(red: 0.92, green: 0.90, blue: 0.98)
    static let headerGradientEnd = Color(red: 0.88, green: 0.92, blue: 0.98)
    static let headerBackground = Color(red: 0.95, green: 0.95, blue: 0.98)
    static let headerPattern = Color(red: 0.85, green: 0.85, blue: 0.92)
    
    // Vibrant accent colors
    static let goldAccent = Color(red: 0.85, green: 0.60, blue: 0.15)         // Deep gold
    static let greenProgress = Color(red: 0.15, green: 0.75, blue: 0.50)      // Emerald
    static let pinkAccent = Color(red: 0.90, green: 0.30, blue: 0.50)         // Rose pink
    static let tealAccent = Color(red: 0.20, green: 0.70, blue: 0.80)         // Teal
    static let orangeAccent = Color(red: 0.95, green: 0.45, blue: 0.20)       // Vibrant orange
    static let purpleAccent = Color(red: 0.55, green: 0.35, blue: 0.90)       // Deep purple
    
    // Background colors - Light mode
    static let pageBackground = Color(red: 0.98, green: 0.98, blue: 1.0)      // Off-white
    static let cardBackground = Color.white                                    // White card
    static let searchBackground = Color(red: 0.96, green: 0.96, blue: 0.98)
    
    // Glass colors - For light mode
    static let glassBackground = Color.black.opacity(0.03)
    static let glassBorder = Color.black.opacity(0.08)
    static let glassHighlight = Color.white.opacity(0.80)
    
    // Text colors - Dark on light
    static let primaryText = Color(red: 0.12, green: 0.12, blue: 0.15)
    static let secondaryText = Color(red: 0.45, green: 0.45, blue: 0.55)
    static let lightText = Color.white
    
    // Progress bar
    static let progressBackground = Color(red: 0.90, green: 0.90, blue: 0.92)
    
    // Gradient presets
    static let primaryGradient = LinearGradient(
        colors: [purpleAccent, tealAccent],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let accentGradient = LinearGradient(
        colors: [pinkAccent, orangeAccent],
        startPoint: .leading,
        endPoint: .trailing
    )
    
    static let headerGradient = LinearGradient(
        colors: [
            Color(red: 0.95, green: 0.93, blue: 0.98),
            Color(red: 0.92, green: 0.95, blue: 0.98),
            Color(red: 0.90, green: 0.92, blue: 0.98)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// MARK: - App Fonts
struct AppFonts {
    static func logoFont() -> Font {
        .system(size: 14, weight: .bold)
    }
    
    static func titleFont() -> Font {
        .system(size: 36, weight: .bold)
    }
    
    static func subtitleFont() -> Font {
        .system(size: 18, weight: .regular)
    }
    
    static func statsNumber() -> Font {
        .system(size: 42, weight: .bold)
    }
    
    static func statsLabel() -> Font {
        .system(size: 14, weight: .medium)
    }
    
    static func sectionTitle() -> Font {
        .system(size: 24, weight: .bold)
    }
    
    static func sectionSubtitle() -> Font {
        .system(size: 14, weight: .regular)
    }
    
    static func cardTitle() -> Font {
        .system(size: 18, weight: .bold)
    }
    
    static func cardDescription() -> Font {
        .system(size: 14, weight: .regular)
    }
    
    static func cardBadge() -> Font {
        .system(size: 11, weight: .semibold)
    }
    
    static func cardTags() -> Font {
        .system(size: 13, weight: .semibold)
    }
    
    static func cardLocation() -> Font {
        .system(size: 13, weight: .regular)
    }
    
    static func progressText() -> Font {
        .system(size: 12, weight: .medium)
    }
    
    static func activityTitle() -> Font {
        .system(size: 16, weight: .semibold)
    }
    
    static func activitySubtitle() -> Font {
        .system(size: 14, weight: .regular)
    }
    
    static func activityTimestamp() -> Font {
        .system(size: 14, weight: .regular)
    }
}

// MARK: - App Dimensions
struct AppDimensions {
    static let horizontalPadding: CGFloat = 24
    static let cardCornerRadius: CGFloat = 20
    static let cardSpacing: CGFloat = 16
    static let collectionCardWidth: CGFloat = 320
    static let collectionCardImageHeight: CGFloat = 160
    static let progressBarHeight: CGFloat = 6
    static let statsCardHeight: CGFloat = 130
    static let searchBarHeight: CGFloat = 52
    static let glassBorderWidth: CGFloat = 1.5
    static let glassBlurRadius: CGFloat = 10
}

// MARK: - Glass Card Modifier
struct GlassCardModifier: ViewModifier {
    var cornerRadius: CGFloat = AppDimensions.cardCornerRadius
    
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    // Solid white background for light theme
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(Color.white)
                    
                    // Subtle border
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(
                            Color.black.opacity(0.08),
                            lineWidth: AppDimensions.glassBorderWidth
                        )
                }
            )
            .shadow(color: Color.black.opacity(0.05), radius: 12, x: 0, y: 4)
    }
}

// MARK: - Glass Stats Card Modifier
struct GlassStatsCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    // Solid white background for light theme
                    RoundedRectangle(cornerRadius: AppDimensions.cardCornerRadius)
                        .fill(Color.white)
                    
                    // Subtle border
                    RoundedRectangle(cornerRadius: AppDimensions.cardCornerRadius)
                        .stroke(Color.black.opacity(0.06), lineWidth: 1)
                }
            )
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
    }
}

// MARK: - Glass Search Bar Modifier
struct GlassSearchBarModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    // Light background for search bar
                    RoundedRectangle(cornerRadius: AppDimensions.cardCornerRadius)
                        .fill(Color(red: 0.96, green: 0.96, blue: 0.98))
                    
                    // Subtle border
                    RoundedRectangle(cornerRadius: AppDimensions.cardCornerRadius)
                        .stroke(Color.black.opacity(0.08), lineWidth: 1)
                }
            )
            .shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 2)
    }
}

// MARK: - View Extensions
extension View {
    func glassCard(cornerRadius: CGFloat = AppDimensions.cardCornerRadius) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius))
    }
    
    func glassStatsCard() -> some View {
        modifier(GlassStatsCardModifier())
    }
    
    func glassSearchBar() -> some View {
        modifier(GlassSearchBarModifier())
    }
}
