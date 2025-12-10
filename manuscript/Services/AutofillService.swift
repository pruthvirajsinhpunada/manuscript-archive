//
//  AutofillService.swift
//  manuscript
//
//  Created by Claude on 10/12/25.
//

import Foundation

/// Service for auto-filling annotation forms from XML data
class AutofillService {
    
    static let shared = AutofillService()
    
    private let xmlParser = XMLParserService()
    
    // Base path for the dataset
    private let datasetBasePath = "/Users/pruthvirajsinhpunada/Desktop/City Circle/hackthlon/Hackathon Tema 1 - Dataset completo manoscritti"
    
    private init() {}
    
    /// Auto-fill an annotation from XML data for a given collection
    /// - Parameters:
    ///   - annotation: The annotation to fill (inout)
    ///   - collectionFolderName: The collection folder name
    /// - Returns: True if autofill was successful
    @discardableResult
    func autofillAnnotation(_ annotation: inout Annotation, forCollection collectionFolderName: String) -> Bool {
        guard let parsedData = xmlParser.parseXMLForCollection(
            folderName: collectionFolderName,
            basePath: datasetBasePath
        ) else {
            print("❌ Failed to parse XML for collection: \(collectionFolderName)")
            return false
        }
        
        // Fill Esterna fields
        fillEsternaFields(&annotation, from: parsedData)
        
        // Fill Interna fields
        fillInternaFields(&annotation, from: parsedData)
        
        print("✅ Autofill completed for collection: \(collectionFolderName)")
        return true
    }
    
    /// Auto-fill annotation from a specific XML file URL
    /// - Parameters:
    ///   - annotation: The annotation to fill
    ///   - xmlURL: URL to the XML file
    /// - Returns: True if successful
    @discardableResult
    func autofillAnnotation(_ annotation: inout Annotation, fromXMLAt xmlURL: URL) -> Bool {
        guard let parsedData = xmlParser.parseXML(at: xmlURL) else {
            print("❌ Failed to parse XML at: \(xmlURL.path)")
            return false
        }
        
        fillEsternaFields(&annotation, from: parsedData)
        fillInternaFields(&annotation, from: parsedData)
        
        return true
    }
    
    // MARK: - Private Fill Methods
    
    private func fillEsternaFields(_ annotation: inout Annotation, from data: ParsedManuscriptData) {
        // Section 1: Identificazione del manoscritto
        annotation.cnmd = data.cnmd
        annotation.lingue = inferLanguage(from: data)
        
        // Section 2: Datazione
        // Determine date format based on available data
        if !data.dataAnno1.isEmpty && !data.dataAnno2.isEmpty && data.dataAnno1 != data.dataAnno2 {
            // AAAA-AAAA format (date range)
            annotation.formatoDataAAAAAAAA = true
            annotation.formatoDataAAAA = false
            annotation.formatoDataAAAAMMGG = false
            annotation.formatoDataAAAAMM = false
        } else if !data.dataAnno1.isEmpty {
            // Single year AAAA format
            annotation.formatoDataAAAA = true
            annotation.formatoDataAAAAAAAA = false
            annotation.formatoDataAAAAMMGG = false
            annotation.formatoDataAAAAMM = false
        }
        
        // Date values
        annotation.dataAnno = data.dataAnno1
        annotation.dataAnno2 = data.dataAnno2
        
        // Tipo data (Espressa, Desumibile, Stimata)
        switch data.tipoData.lowercased() {
        case "espressa":
            annotation.tipoDataEspressa = true
            annotation.tipoDataDesumibile = false
            annotation.tipoDataStimata = false
        case "desumibile":
            annotation.tipoDataEspressa = false
            annotation.tipoDataDesumibile = true
            annotation.tipoDataStimata = false
        case "stimata":
            annotation.tipoDataEspressa = false
            annotation.tipoDataDesumibile = false
            annotation.tipoDataStimata = true
        default:
            break
        }
        
        // Era - default to Christian era for European manuscripts
        annotation.eraCristiana = true
        
        // Materia
        switch data.materia.lowercased() {
        case "cartaceo":
            annotation.materiaCartaceo = true
            annotation.materiaMembranaceo = false
            annotation.materiaMisto = false
            annotation.materiaPapiraceo = false
            annotation.materiaAltroSupporto = false
        case "membranaceo":
            annotation.materiaCartaceo = false
            annotation.materiaMembranaceo = true
            annotation.materiaMisto = false
            annotation.materiaPapiraceo = false
            annotation.materiaAltroSupporto = false
        case "misto":
            annotation.materiaCartaceo = false
            annotation.materiaMembranaceo = false
            annotation.materiaMisto = true
            annotation.materiaPapiraceo = false
            annotation.materiaAltroSupporto = false
        case "papiraceo":
            annotation.materiaCartaceo = false
            annotation.materiaMembranaceo = false
            annotation.materiaMisto = false
            annotation.materiaPapiraceo = true
            annotation.materiaAltroSupporto = false
        default:
            break
        }
        
        // Consistenza
        annotation.guardieIniziali = data.guardieIniziali
        annotation.corpo = data.corpo
        annotation.guardieFinali = data.guardieFinali
    }
    
    private func fillInternaFields(_ annotation: inout Annotation, from data: ParsedManuscriptData) {
        // Section 1: Identificazione generale del testo
        annotation.internaCarta = data.posizione
        
        // Testo autografato - check if autore/autografo info exists
        if data.autore.lowercased().contains("autograf") {
            annotation.testoAutografatoSi = true
            annotation.testoAutografatoNo = false
        } else {
            annotation.testoAutografatoSi = false
            annotation.testoAutografatoNo = true
        }
        
        // Section 2: Titoli
        switch data.tipologiaTitolo.lowercased() {
        case "presente":
            annotation.tipologiaTitoloPresente = true
            annotation.tipologiaTitoloAggiunto = false
            annotation.tipologiaTitoloIdentificato = false
        case "aggiunto":
            annotation.tipologiaTitoloPresente = false
            annotation.tipologiaTitoloAggiunto = true
            annotation.tipologiaTitoloIdentificato = false
        case "identificato":
            annotation.tipologiaTitoloPresente = false
            annotation.tipologiaTitoloAggiunto = false
            annotation.tipologiaTitoloIdentificato = true
        default:
            annotation.tipologiaTitoloPresente = true // default
        }
        
        annotation.internaTitolo = data.titolo
        
        // Section 3: Incipit - defaults (XML may not have this)
        // These would need actual incipit data from the manuscript
        annotation.acefaloNo = true  // Default to No
    }
    
    private func inferLanguage(from data: ParsedManuscriptData) -> String {
        // Most manuscripts in the Italian dataset are in Latin
        // Could be enhanced with actual textLang parsing
        if data.titolo.lowercased().contains("latin") {
            return "Latino"
        } else if data.region.lowercased().contains("italia") {
            return "Latino, Volgare"
        }
        return "Latino"
    }
    
    // MARK: - Collection Folder Name Lookup
    
    /// Get folder name for a collection
    func getFolderName(for collectionName: String) -> String? {
        let folderMappings: [String: String] = [
            "Biblioteca Civica Queriniana di Brescia": "Brescia_Manoscritti_ms.C_II.14",
            "Abbazia di Montecassino": "Cassino_Manoscritti_Cod.822",
            "Biblioteca Nazionale Braidense Milano": "MilanoBibliotecaNazionaleBraidenseAC._X.37",
            "Biblioteca Universitaria di Pavia": "Pavia_Manoscritti_Aldini_Ms.Ald.473",
            "Biblioteca Estense Universitaria Modena - Lettere II.13": "Modena_LettereAntiche.II.13",
            "Biblioteca Estense Universitaria Modena - Lettere II.9": "Modena_LettereAntiche.II.9",
            "Biblioteca Estense Universitaria Modena - Manoscritti II.11": "Modena_LettereAntiche_II.11",
            "Biblioteca Universitaria di Bologna": "Bologna_FrammentiManoscritti_BustaIX"
        ]
        
        return folderMappings[collectionName]
    }
    
    /// Get all available collection folder names
    var availableCollections: [String] {
        return [
            "Brescia_Manoscritti_ms.C_II.14",
            "Cassino_Manoscritti_Cod.822",
            "MilanoBibliotecaNazionaleBraidenseAC._X.37",
            "Pavia_Manoscritti_Aldini_Ms.Ald.473",
            "Modena_LettereAntiche.II.13",
            "Modena_LettereAntiche.II.9",
            "Modena_LettereAntiche_II.11",
            "Bologna_FrammentiManoscritti_BustaIX"
        ]
    }
}
