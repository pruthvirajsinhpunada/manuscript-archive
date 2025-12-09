//
//  Activity.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import Foundation

enum ActivityType: String, Codable, CaseIterable {
    case annotationCompleted = "Annotation completed"
    case draftSaved = "Draft saved"
    case reviewRequested = "Review requested"
}

struct Activity: Identifiable, Codable {
    let id: UUID
    let type: ActivityType
    let subtitle: String  // Manuscript filename
    let timestamp: Date
    
    var title: String {
        type.rawValue
    }
    
    var timeAgo: String {
        let calendar = Calendar.current
        let now = Date()
        let components = calendar.dateComponents([.minute, .hour, .day], from: timestamp, to: now)
        
        if let days = components.day, days > 0 {
            if days == 1 {
                return "Yesterday"
            } else if days < 7 {
                return "\(days) days ago"
            } else {
                let formatter = DateFormatter()
                formatter.dateFormat = "MMM d"
                return formatter.string(from: timestamp)
            }
        } else if let hours = components.hour, hours > 0 {
            return "\(hours) hour\(hours == 1 ? "" : "s") ago"
        } else if let minutes = components.minute, minutes > 0 {
            return "\(minutes) minute\(minutes == 1 ? "" : "s") ago"
        } else {
            return "Just now"
        }
    }
}

// MARK: - Data Loading
extension Activity {
    /// Load real activities from persistent storage
    static func loadActivities() -> [Activity] {
        return AnnotationStorage.shared.loadActivities()
    }
}
