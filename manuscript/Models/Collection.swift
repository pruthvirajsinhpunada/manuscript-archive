//
//  Collection.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import Foundation

struct ManuscriptCollection: Identifiable {
    let id: UUID
    let name: String
    let description: String
    let dateRange: String
    let languages: [String]
    let location: String
    let imageName: String
    let annotatedCount: Int
    let totalCount: Int
    let folderName: String
    
    var progressPercentage: Double {
        guard totalCount > 0 else { return 0 }
        return Double(annotatedCount) / Double(totalCount) * 100
    }
    
    var progressText: String {
        "\(annotatedCount) / \(totalCount) annotated"
    }
    
    var percentageText: String {
        "\(Int(progressPercentage))%"
    }
}

// MARK: - Real Italian Manuscript Collections
extension ManuscriptCollection {
    static let italianCollections: [ManuscriptCollection] = [
        ManuscriptCollection(
            id: UUID(),
            name: "Brescia_Manoscritti_ms.C_II.14",
            description: "Latin and Italian letters by Felix Felicianus, humanist and antiquarian (1490-1510). Humanistic cursive script.",
            dateRange: "1490 - 1510",
            languages: ["Latin", "Italian"],
            location: "Biblioteca Queriniana, Brescia",
            imageName: "brescia_manuscript",
            annotatedCount: 0,
            totalCount: 191,
            folderName: "Brescia_Manoscritti_ms.C_II.14"
        ),
        ManuscriptCollection(
            id: UUID(),
            name: "Cassino_Manoscritti_Cod.822",
            description: "Petrarch's Canzoniere and Trionfi, with biography by Leonardo Bruni. 15th century humanistic script on parchment.",
            dateRange: "1401 - 1500",
            languages: ["Latin", "Italian"],
            location: "Montecassino Abbey, Cassino",
            imageName: "cassino_manuscript",
            annotatedCount: 0,
            totalCount: 391,
            folderName: "Cassino_Manoscritti_Cod.822"
        ),
        ManuscriptCollection(
            id: UUID(),
            name: "MilanoBibliotecaNazionaleBraidenseAC._X.37",
            description: "Medieval manuscript from the Braidense National Library, one of Italy's major historical collections.",
            dateRange: "14th - 15th century",
            languages: ["Latin", "Italian"],
            location: "Biblioteca Braidense, Milano",
            imageName: "milano_manuscript",
            annotatedCount: 0,
            totalCount: 401,
            folderName: "MilanoBibliotecaNazionaleBraidenseAC._X.37"
        ),
        ManuscriptCollection(
            id: UUID(),
            name: "Pavia_Manoscritti_Aldini_Ms.Ald.473",
            description: "Renaissance manuscript from the Aldini collection, housed at the University Library of Pavia.",
            dateRange: "16th century",
            languages: ["Latin", "Italian"],
            location: "Biblioteca Universitaria, Pavia",
            imageName: "pavia_manuscript",
            annotatedCount: 0,
            totalCount: 266,
            folderName: "Pavia_Manoscritti_Aldini_Ms.Ald.473"
        ),
        ManuscriptCollection(
            id: UUID(),
            name: "Modena_LettereAntiche.II.13",
            description: "Ancient letters from the Estense archive documenting medieval and Renaissance correspondence.",
            dateRange: "14th - 15th century",
            languages: ["Latin", "Italian"],
            location: "Archivio di Stato, Modena",
            imageName: "modena_manuscript_1",
            annotatedCount: 0,
            totalCount: 27,
            folderName: "Modena_LettereAntiche.II.13"
        ),
        ManuscriptCollection(
            id: UUID(),
            name: "Modena_LettereAntiche.II.14",
            description: "Ancient letters collection II.14 from the Estense archive, continuation of the historical correspondence.",
            dateRange: "14th - 15th century",
            languages: ["Latin", "Italian"],
            location: "Archivio di Stato, Modena",
            imageName: "modena_manuscript_2",
            annotatedCount: 0,
            totalCount: 6,
            folderName: "Modena_LettereAntiche.II.14"
        ),
        ManuscriptCollection(
            id: UUID(),
            name: "Modena_Manoscritti.II.12",
            description: "Medieval manuscript codex II.12 from the Estense Library collection.",
            dateRange: "14th - 15th century",
            languages: ["Latin", "Italian"],
            location: "Archivio di Stato, Modena",
            imageName: "modena_manuscript_3",
            annotatedCount: 0,
            totalCount: 7,
            folderName: "Modena_Manoscritti.II.12"
        ),
        ManuscriptCollection(
            id: UUID(),
            name: "Bologna_FrammentiManoscritti_BustaIX",
            description: "Oratio by Blasius Cardoli (1426). Latin manuscript fragment from Bologna State Archives.",
            dateRange: "1501 - 1550",
            languages: ["Latin"],
            location: "Archivio di Stato, Bologna",
            imageName: "bologna_manuscript",
            annotatedCount: 0,
            totalCount: 1,
            folderName: "Bologna_FrammentiManoscritti_BustaIX"
        )
    ]
    
    // Keep sampleCollections as alias for backwards compatibility
    static let sampleCollections: [ManuscriptCollection] = italianCollections
}
