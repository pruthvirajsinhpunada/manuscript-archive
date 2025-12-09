//
//  AnnotationStorage.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import Foundation

/// Manages persistent storage of manuscript annotation statuses and data
class AnnotationStorage {
    static let shared = AnnotationStorage()
    
    private let userDefaults = UserDefaults.standard
    private let statusKey = "manuscript_statuses"
    
    private init() {}
    
    // MARK: - Status Management
    
    /// Load the status for a specific manuscript
    /// - Parameter manuscriptID: Unique identifier for the manuscript (typically filename)
    /// - Returns: Saved status or .pending if not found
    func loadStatus(for manuscriptID: String) -> ManuscriptStatus {
        guard let statusDict = userDefaults.dictionary(forKey: statusKey) as? [String: String],
              let statusString = statusDict[manuscriptID],
              let status = ManuscriptStatus(rawValue: statusString) else {
            return .pending
        }
        return status
    }
    
    /// Save the status for a specific manuscript
    /// - Parameters:
    ///   - status: The status to save
    ///   - manuscriptID: Unique identifier for the manuscript
    func saveStatus(_ status: ManuscriptStatus, for manuscriptID: String) {
        var statusDict = userDefaults.dictionary(forKey: statusKey) as? [String: String] ?? [:]
        statusDict[manuscriptID] = status.rawValue
        userDefaults.set(statusDict, forKey: statusKey)
        userDefaults.synchronize()
    }
    
    /// Get all saved statuses
    /// - Returns: Dictionary mapping manuscript IDs to their statuses
    func getAllStatuses() -> [String: ManuscriptStatus] {
        guard let statusDict = userDefaults.dictionary(forKey: statusKey) as? [String: String] else {
            return [:]
        }
        
        var result: [String: ManuscriptStatus] = [:]
        for (key, value) in statusDict {
            if let status = ManuscriptStatus(rawValue: value) {
                result[key] = status
            }
        }
        return result
    }
    
    /// Clear all saved statuses (useful for testing/reset)
    func clearAllStatuses() {
        userDefaults.removeObject(forKey: statusKey)
        userDefaults.synchronize()
    }
    
    
    // MARK: - Activity Logging
    
    private let activitiesKey = "manuscript_activities"
    private let maxActivities = 10  // Keep only the most recent 10 activities
    
    /// Log a new activity
    /// - Parameters:
    ///   - type: Type of activity
    ///   - manuscriptFilename: Name of the manuscript
    func logActivity(type: ActivityType, manuscriptFilename: String) {
        var activities = loadActivities()
        
        let newActivity = Activity(
            id: UUID(),
            type: type,
            subtitle: manuscriptFilename,
            timestamp: Date()
        )
        
        // Add to beginning of array (most recent first)
        activities.insert(newActivity, at: 0)
        
        // Keep only the most recent activities
        if activities.count > maxActivities {
            activities = Array(activities.prefix(maxActivities))
        }
        
        saveActivities(activities)
    }
    
    /// Load all saved activities
    /// - Returns: Array of activities, sorted by most recent first
    func loadActivities() -> [Activity] {
        guard let data = userDefaults.data(forKey: activitiesKey),
              let activities = try? JSONDecoder().decode([Activity].self, from: data) else {
            return []
        }
        return activities.sorted { $0.timestamp > $1.timestamp }
    }
    
    /// Save activities to storage
    private func saveActivities(_ activities: [Activity]) {
        if let data = try? JSONEncoder().encode(activities) {
            userDefaults.set(data, forKey: activitiesKey)
            userDefaults.synchronize()
        }
    }
    
    /// Clear all activities (useful for testing/reset)
    func clearAllActivities() {
        userDefaults.removeObject(forKey: activitiesKey)
        userDefaults.synchronize()
    }
    
    // MARK: - Annotation Data (Future Implementation)
    
    // TODO: Add methods to save/load annotation form data
    // func saveAnnotation(_ annotation: Annotation, for manuscriptID: String)
    // func loadAnnotation(for manuscriptID: String) -> Annotation?
}
