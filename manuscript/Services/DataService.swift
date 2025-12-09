//
//  DataService.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import Foundation
import SwiftUI

class DataService {
    static let shared = DataService()
    
    // Path to the dataset folder
    static let datasetBasePath = "/Users/pruthvirajsinhpunada/Desktop/City Circle/hackthlon/Hackathon Tema 1 - Dataset completo manoscritti"
    
    private init() {}
    
    // MARK: - Load Collections
    func loadCollections() -> [ManuscriptCollection] {
        return ManuscriptCollection.italianCollections
    }
    
    // MARK: - Load Manuscripts for a Collection
    func loadManuscripts(for collection: ManuscriptCollection) -> [Manuscript] {
        let imagesPath = "\(DataService.datasetBasePath)/\(collection.folderName)/Immagini"
        
        var manuscripts: [Manuscript] = []
        
        do {
            let fileManager = FileManager.default
            let imageFiles = try fileManager.contentsOfDirectory(atPath: imagesPath)
                .filter { $0.hasSuffix(".jpg") || $0.hasSuffix(".JPG") }
                .sorted()
            
            for (index, filename) in imageFiles.enumerated() {
                let imagePath = "\(imagesPath)/\(filename)"
                let transcriptionPath = getTranscriptionPath(for: filename, collection: collection)
                
                // Load saved status from persistent storage
                let status = AnnotationStorage.shared.loadStatus(for: filename)
                
                let manuscript = Manuscript(
                    id: UUID(),
                    filename: filename,
                    imageName: filename,
                    status: status,
                    imagePath: imagePath,
                    transcriptionPath: transcriptionPath
                )
                manuscripts.append(manuscript)
            }
        } catch {
            print("Error loading manuscripts: \(error)")
        }
        
        return manuscripts
    }
    
    // MARK: - Get Transcription Path
    private func getTranscriptionPath(for imageFilename: String, collection: ManuscriptCollection) -> String? {
        let baseName = imageFilename.replacingOccurrences(of: ".jpg", with: "").replacingOccurrences(of: ".JPG", with: "")
        let transcriptionPath = "\(DataService.datasetBasePath)/\(collection.folderName)/Trascrizioni AI non revisionate/\(baseName).txt"
        
        if FileManager.default.fileExists(atPath: transcriptionPath) {
            return transcriptionPath
        }
        return nil
    }
    
    // MARK: - Load Transcription Content
    func loadTranscription(from path: String) -> String? {
        do {
            return try String(contentsOfFile: path, encoding: .utf8)
        } catch {
            print("Error loading transcription: \(error)")
            return nil
        }
    }
    
    // MARK: - Load Image
    func loadImage(from path: String) -> UIImage? {
        return UIImage(contentsOfFile: path)
    }
}
