//
//  Annotation.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

enum AnnotationTab: String, CaseIterable {
    case general = "General"
    case physical = "Physical"
    case script = "Script"
    case content = "Content"
    case visual = "Visual"
    
    var icon: String {
        switch self {
        case .general: return "info.circle"
        case .physical: return "leaf"
        case .script: return "textformat"
        case .content: return "doc.text"
        case .visual: return "photo"
        }
    }
}

enum AnnotationStatus: String {
    case draft = "Draft"
    case inReview = "In Review"
    case approved = "Approved"
    
    var color: Color {
        switch self {
        case .draft: return AppColors.greenProgress
        case .inReview: return AppColors.orangeAccent
        case .approved: return AppColors.tealAccent
        }
    }
}

struct Annotation: Identifiable {
    let id: UUID
    var title: String
    var author: String
    var scribe: String
    var dateWritten: String
    var status: AnnotationStatus
    
    // Physical properties
    var material: String
    var dimensions: String
    var condition: String
    
    // Script properties
    var scriptType: String
    var language: String
    var inkColor: String
    
    // Content properties
    var contentType: String
    var summary: String
    
    // Visual properties
    var illustrations: String
    var decorations: String
    
    init(
        id: UUID = UUID(),
        title: String = "",
        author: String = "",
        scribe: String = "",
        dateWritten: String = "",
        status: AnnotationStatus = .draft,
        material: String = "",
        dimensions: String = "",
        condition: String = "",
        scriptType: String = "",
        language: String = "",
        inkColor: String = "",
        contentType: String = "",
        summary: String = "",
        illustrations: String = "",
        decorations: String = ""
    ) {
        self.id = id
        self.title = title
        self.author = author
        self.scribe = scribe
        self.dateWritten = dateWritten
        self.status = status
        self.material = material
        self.dimensions = dimensions
        self.condition = condition
        self.scriptType = scriptType
        self.language = language
        self.inkColor = inkColor
        self.contentType = contentType
        self.summary = summary
        self.illustrations = illustrations
        self.decorations = decorations
    }
}
