//
//  XMLParserService.swift
//  manuscript
//
//  Created by Claude on 10/12/25.
//

import Foundation

/// Parsed manuscript data from TEI XML
struct ParsedManuscriptData {
    // Esterna fields
    var cnmd: String = ""
    var cnms: String = ""
    var lingue: String = ""
    var dataAnno1: String = ""
    var dataAnno2: String = ""
    var tipoData: String = ""  // "Espressa", "Desumibile", "Stimata"
    var materia: String = ""   // "cartaceo", "membranaceo", etc.
    
    // Interna fields
    var posizione: String = ""
    var titolo: String = ""
    var tipologiaTitolo: String = ""  // "presente", "aggiunto", "identificato"
    var autore: String = ""
    var locus: String = ""
    
    // Additional metadata
    var collection: String = ""
    var institution: String = ""
    var settlement: String = ""
    var region: String = ""
    var country: String = ""
    var segnatura: String = ""
    
    // Physical description
    var guardieIniziali: String = ""
    var corpo: String = ""
    var guardieFinali: String = ""
    var altezza: String = ""
    var larghezza: String = ""
}

/// Service for parsing TEI XML manuscript files
class XMLParserService: NSObject {
    
    private var currentElement = ""
    private var currentAttributes: [String: String] = [:]
    private var parsedData = ParsedManuscriptData()
    private var characterBuffer = ""
    
    // Tracking nested elements
    private var inOrigDate = false
    private var inMaterial = false
    private var inTitle = false
    private var inLocus = false
    private var inMeasure = false
    private var origDateCount = 0
    
    /// Parse a TEI XML file and extract manuscript data
    /// - Parameter url: URL to the XML file
    /// - Returns: Parsed manuscript data or nil if parsing fails
    func parseXML(at url: URL) -> ParsedManuscriptData? {
        // Reset state
        parsedData = ParsedManuscriptData()
        currentElement = ""
        characterBuffer = ""
        origDateCount = 0
        
        guard let parser = XMLParser(contentsOf: url) else {
            print("❌ Failed to create XML parser for: \(url.path)")
            return nil
        }
        
        parser.delegate = self
        
        if parser.parse() {
            print("✅ Successfully parsed XML: \(url.lastPathComponent)")
            return parsedData
        } else {
            print("❌ Failed to parse XML: \(parser.parserError?.localizedDescription ?? "Unknown error")")
            return nil
        }
    }
    
    /// Find and parse XML file for a given collection folder name
    /// - Parameter collectionFolderName: Name of the collection folder
    /// - Returns: Parsed manuscript data or nil
    func parseXMLForCollection(folderName: String, basePath: String) -> ParsedManuscriptData? {
        // Construct expected XML path
        let xmlFileName = "\(folderName).xml"
        let xmlPath = "\(basePath)/\(folderName)/\(xmlFileName)"
        let url = URL(fileURLWithPath: xmlPath)
        
        if FileManager.default.fileExists(atPath: xmlPath) {
            return parseXML(at: url)
        } else {
            print("⚠️ XML file not found at: \(xmlPath)")
            return nil
        }
    }
}

// MARK: - XMLParserDelegate
extension XMLParserService: XMLParserDelegate {
    
    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String : String] = [:]) {
        currentElement = elementName
        currentAttributes = attributeDict
        characterBuffer = ""
        
        switch elementName {
        case "origDate":
            inOrigDate = true
            // Check for date type (Stimata, Espressa, Desumibile)
            if let type = attributeDict["type"] {
                parsedData.tipoData = type
            }
            // Check for date range
            if let from = attributeDict["from"], let to = attributeDict["to"] {
                if parsedData.dataAnno1.isEmpty {
                    parsedData.dataAnno1 = from
                    parsedData.dataAnno2 = to
                }
            }
            
        case "material":
            inMaterial = true
            if let ref = attributeDict["ref"] {
                // Extract material type from ref (e.g., "#cartaceo" -> "cartaceo")
                let material = ref.replacingOccurrences(of: "#", with: "")
                if attributeDict["type"] == "corpo" {
                    parsedData.materia = material
                }
            }
            
        case "title":
            inTitle = true
            if let subtype = attributeDict["subtype"] {
                parsedData.tipologiaTitolo = subtype
            }
            
        case "locus":
            inLocus = true
            
        case "measure":
            inMeasure = true
            if let type = attributeDict["type"], let quantity = attributeDict["quantity"] {
                switch type {
                case "guardie-iniziali":
                    parsedData.guardieIniziali = quantity
                case "corpo":
                    parsedData.corpo = quantity
                case "guardie-finali":
                    parsedData.guardieFinali = quantity
                case "altezza":
                    parsedData.altezza = quantity
                case "base":
                    parsedData.larghezza = quantity
                default:
                    break
                }
            }
            
        case "idno":
            // Will capture content in foundCharacters
            break
            
        default:
            break
        }
    }
    
    func parser(_ parser: XMLParser, foundCharacters string: String) {
        characterBuffer += string
    }
    
    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        let content = characterBuffer.trimmingCharacters(in: .whitespacesAndNewlines)
        
        switch elementName {
        case "idno":
            if let type = currentAttributes["type"] {
                switch type {
                case "CNMD":
                    parsedData.cnmd = content
                case "CNMS":
                    parsedData.cnms = content
                case "segnatura":
                    parsedData.segnatura = content
                default:
                    break
                }
            }
            
        case "origDate":
            // Capture year values inside origDate
            if inOrigDate && currentAttributes["type"] == "anno" {
                origDateCount += 1
                if origDateCount == 1 {
                    parsedData.dataAnno1 = content
                } else if origDateCount == 2 {
                    parsedData.dataAnno2 = content
                }
            }
            inOrigDate = false
            
        case "country":
            parsedData.country = content
            
        case "region":
            parsedData.region = content
            
        case "settlement":
            parsedData.settlement = content
            
        case "institution":
            parsedData.institution = content
            
        case "collection":
            parsedData.collection = content
            
        case "quote":
            // Title text inside <title><quote>
            if inTitle && !content.isEmpty {
                parsedData.titolo = content
            }
            
        case "title":
            inTitle = false
            
        case "locus":
            if !content.isEmpty && parsedData.posizione.isEmpty {
                parsedData.posizione = content
            }
            inLocus = false
            
        case "material":
            inMaterial = false
            
        case "measure":
            inMeasure = false
            
        default:
            break
        }
        
        characterBuffer = ""
    }
    
    func parser(_ parser: XMLParser, parseErrorOccurred parseError: Error) {
        print("❌ XML Parse Error: \(parseError.localizedDescription)")
    }
}
