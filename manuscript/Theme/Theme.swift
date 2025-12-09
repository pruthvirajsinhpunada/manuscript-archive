//
//  Theme.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

// MARK: - App Colors
struct AppColors {
    // Header colors
    static let headerBackground = Color(red: 0.45, green: 0.35, blue: 0.25)
    static let headerPattern = Color(red: 0.55, green: 0.45, blue: 0.35)
    
    // Accent colors
    static let goldAccent = Color(red: 0.72, green: 0.53, blue: 0.20)
    static let greenProgress = Color(red: 0.35, green: 0.65, blue: 0.35)
    static let pinkAccent = Color(red: 0.92, green: 0.40, blue: 0.55)
    static let tealAccent = Color(red: 0.25, green: 0.65, blue: 0.60)
    static let orangeAccent = Color(red: 0.85, green: 0.55, blue: 0.20)
    
    // Background colors
    static let pageBackground = Color(red: 0.96, green: 0.94, blue: 0.90)
    static let cardBackground = Color.white
    static let searchBackground = Color.white
    
    // Text colors
    static let primaryText = Color(red: 0.15, green: 0.15, blue: 0.15)
    static let secondaryText = Color(red: 0.45, green: 0.45, blue: 0.45)
    static let lightText = Color.white
    
    // Progress bar
    static let progressBackground = Color(red: 0.90, green: 0.88, blue: 0.85)
}

// MARK: - App Fonts
struct AppFonts {
    static func logoFont() -> Font {
        .system(size: 14, weight: .semibold)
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
        .system(size: 14, weight: .regular)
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
        .system(size: 11, weight: .medium)
    }
    
    static func cardTags() -> Font {
        .system(size: 13, weight: .medium)
    }
    
    static func cardLocation() -> Font {
        .system(size: 13, weight: .regular)
    }
    
    static func progressText() -> Font {
        .system(size: 12, weight: .regular)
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
    static let cardCornerRadius: CGFloat = 16
    static let cardSpacing: CGFloat = 16
    static let collectionCardWidth: CGFloat = 320
    static let collectionCardImageHeight: CGFloat = 160
    static let progressBarHeight: CGFloat = 6
    static let statsCardHeight: CGFloat = 130
    static let searchBarHeight: CGFloat = 52
}
