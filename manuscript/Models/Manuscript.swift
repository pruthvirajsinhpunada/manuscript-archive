//
//  Manuscript.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

enum ManuscriptStatus: String, CaseIterable {
    case pending = "Pending"
    case inProgress = "In Progress"
    case done = "Done"
    
    var color: Color {
        switch self {
        case .pending: return AppColors.orangeAccent
        case .inProgress: return AppColors.pinkAccent
        case .done: return AppColors.greenProgress
        }
    }
}

struct Manuscript: Identifiable {
    let id: UUID
    let filename: String
    let imageName: String
    let status: ManuscriptStatus
    let imagePath: String?
    let transcriptionPath: String?
    
    init(id: UUID = UUID(), filename: String, imageName: String, status: ManuscriptStatus, imagePath: String? = nil, transcriptionPath: String? = nil) {
        self.id = id
        self.filename = filename
        self.imageName = imageName
        self.status = status
        self.imagePath = imagePath
        self.transcriptionPath = transcriptionPath
    }
}

// MARK: - Data Loading
extension Manuscript {
    static func loadManuscripts(for collection: ManuscriptCollection) -> [Manuscript] {
        return DataService.shared.loadManuscripts(for: collection)
    }
    
    static func stats(from manuscripts: [Manuscript]) -> (total: Int, pending: Int, inProgress: Int, completed: Int) {
        let pending = manuscripts.filter { $0.status == .pending }.count
        let inProgress = manuscripts.filter { $0.status == .inProgress }.count
        let completed = manuscripts.filter { $0.status == .done }.count
        return (manuscripts.count, pending, inProgress, completed)
    }
}

