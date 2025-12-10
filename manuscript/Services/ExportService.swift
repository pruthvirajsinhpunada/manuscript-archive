//
//  ExportService.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 10/12/25.
//

import Foundation
import PDFKit
import UIKit

class ExportService {
    static let shared = ExportService()
    
    private init() {}
    
    // MARK: - Export Functions
    
    func exportAnnotation(
        annotation: Annotation,
        manuscriptFilename: String,
        formats: Set<ExportFormat>,
        includeImage: Bool,
        includeMetadata: Bool,
        imagePath: String? = nil
    ) async throws -> [URL] {
        var exportedFiles: [URL] = []
        
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let exportFolder = documentsPath.appendingPathComponent("Exports", isDirectory: true)
        
        // Create exports folder if it doesn't exist
        try? FileManager.default.createDirectory(at: exportFolder, withIntermediateDirectories: true)
        
        let baseName = manuscriptFilename.replacingOccurrences(of: ".tif", with: "")
            .replacingOccurrences(of: ".jpg", with: "")
            .replacingOccurrences(of: ".png", with: "")
        
        for format in formats {
            let fileURL: URL
            
            switch format {
            case .pdf:
                fileURL = try await exportToPDF(
                    annotation: annotation,
                    baseName: baseName,
                    exportFolder: exportFolder,
                    includeImage: includeImage,
                    includeMetadata: includeMetadata,
                    imagePath: imagePath
                )
            case .xml:
                fileURL = try exportToXML(
                    annotation: annotation,
                    baseName: baseName,
                    exportFolder: exportFolder,
                    includeMetadata: includeMetadata
                )
            case .teiMs:
                fileURL = try exportToTEIMS(
                    annotation: annotation,
                    baseName: baseName,
                    exportFolder: exportFolder,
                    includeMetadata: includeMetadata
                )
            }
            
            exportedFiles.append(fileURL)
        }
        
        return exportedFiles
    }
    
    // MARK: - PDF Export
    
    private func exportToPDF(
        annotation: Annotation,
        baseName: String,
        exportFolder: URL,
        includeImage: Bool,
        includeMetadata: Bool,
        imagePath: String?
    ) async throws -> URL {
        let fileName = "\(baseName)_annotation.pdf"
        let fileURL = exportFolder.appendingPathComponent(fileName)
        
        // Create PDF document
        let pdfMetaData = [
            kCGPDFContextCreator: "Manuscript Archive App",
            kCGPDFContextAuthor: "Manuscript Annotator",
            kCGPDFContextTitle: "\(baseName) Annotation"
        ]
        
        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = pdfMetaData as [String: Any]
        
        let pageWidth: CGFloat = 612 // Letter size
        let pageHeight: CGFloat = 792
        let margin: CGFloat = 50
        let contentWidth = pageWidth - (margin * 2)
        
        let renderer = UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight), format: format)
        
        let data = renderer.pdfData { context in
            context.beginPage()
            
            var yPosition: CGFloat = margin
            
            // Title
            let titleAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.boldSystemFont(ofSize: 24),
                .foregroundColor: UIColor.black
            ]
            let title = "Manuscript Annotation Report"
            title.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: titleAttributes)
            yPosition += 40
            
            // Subtitle
            let subtitleAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 14),
                .foregroundColor: UIColor.gray
            ]
            let subtitle = "File: \(baseName)"
            subtitle.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: subtitleAttributes)
            yPosition += 30
            
            // Date
            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .long
            let dateString = "Generated: \(dateFormatter.string(from: Date()))"
            dateString.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: subtitleAttributes)
            yPosition += 40
            
            // Separator line
            let linePath = UIBezierPath()
            linePath.move(to: CGPoint(x: margin, y: yPosition))
            linePath.addLine(to: CGPoint(x: pageWidth - margin, y: yPosition))
            UIColor.lightGray.setStroke()
            linePath.lineWidth = 1
            linePath.stroke()
            yPosition += 20
            
            // Section: Esterna
            yPosition = drawSection(title: "ESTERNA (External Description)", yPosition: yPosition, margin: margin, contentWidth: contentWidth, context: context)
            
            // Esterna fields
            let esternaFields: [(String, String)] = [
                ("CNMD", annotation.cnmd),
                ("Natura della descrizione", annotation.naturaRecupero ? "Recupero" : (annotation.naturaSchedaPrimaMano ? "Scheda di prima mano" : "N/A")),
                ("Stato di pubblicazione", annotation.statoPubblicazione),
                ("Lingue", annotation.lingue),
                ("Alfabeti", annotation.alfabeti),
                ("Composito", annotation.compositoSi ? "Sì" : (annotation.compositoNo ? "No" : "N/A")),
                ("Frammento", annotation.frammentoSi ? "Sì" : (annotation.frammentoNo ? "No" : "N/A")),
                ("Palinsesto", annotation.palinsestoSi ? "Sì" : (annotation.palinsestoNo ? "No" : "N/A")),
                ("Materia", getMateriaString(annotation: annotation)),
                ("Numero Carte", annotation.numeroCarte)
            ]
            
            for (label, value) in esternaFields {
                if !value.isEmpty && value != "N/A" {
                    yPosition = drawField(label: label, value: value, yPosition: yPosition, margin: margin)
                }
                if yPosition > pageHeight - margin - 50 {
                    context.beginPage()
                    yPosition = margin
                }
            }
            
            yPosition += 20
            
            // Section: Interna
            yPosition = drawSection(title: "INTERNA (Internal Description)", yPosition: yPosition, margin: margin, contentWidth: contentWidth, context: context)
            
            let internaFields: [(String, String)] = [
                ("Posizione", annotation.internaPosizioneEsternaInterna),
                ("Carta", annotation.internaCarta),
                ("Testo Autografato", annotation.testoAutografato ? "Sì" : "No"),
                ("Titolo Elaborato", annotation.titoloElaborato),
                ("Titolo", annotation.internaTitolo),
                ("Alfabeto", annotation.internaAlfabeto)
            ]
            
            for (label, value) in internaFields {
                if !value.isEmpty || label == "Testo Autografato" {
                    yPosition = drawField(label: label, value: value.isEmpty ? "N/A" : value, yPosition: yPosition, margin: margin)
                }
                if yPosition > pageHeight - margin - 50 {
                    context.beginPage()
                    yPosition = margin
                }
            }
        }
        
        try data.write(to: fileURL)
        return fileURL
    }
    
    private func drawSection(title: String, yPosition: CGFloat, margin: CGFloat, contentWidth: CGFloat, context: UIGraphicsPDFRendererContext) -> CGFloat {
        var y = yPosition
        
        let sectionAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.boldSystemFont(ofSize: 16),
            .foregroundColor: UIColor(red: 0.4, green: 0.2, blue: 0.6, alpha: 1.0)
        ]
        title.draw(at: CGPoint(x: margin, y: y), withAttributes: sectionAttributes)
        y += 30
        
        return y
    }
    
    private func drawField(label: String, value: String, yPosition: CGFloat, margin: CGFloat) -> CGFloat {
        var y = yPosition
        
        let labelAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.boldSystemFont(ofSize: 12),
            .foregroundColor: UIColor.darkGray
        ]
        let valueAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 12),
            .foregroundColor: UIColor.black
        ]
        
        "\(label):".draw(at: CGPoint(x: margin, y: y), withAttributes: labelAttributes)
        value.draw(at: CGPoint(x: margin + 150, y: y), withAttributes: valueAttributes)
        y += 20
        
        return y
    }
    
    private func getMateriaString(annotation: Annotation) -> String {
        var materials: [String] = []
        if annotation.materiaMembranaceo { materials.append("Membranaceo") }
        if annotation.materiaCartaceo { materials.append("Cartaceo") }
        if annotation.materiaMisto { materials.append("Misto") }
        if annotation.materiaPapiraceo { materials.append("Papiraceo") }
        if annotation.materiaAltroSupporto { materials.append("Altro Supporto") }
        return materials.isEmpty ? "N/A" : materials.joined(separator: ", ")
    }
    
    // MARK: - XML Export
    
    private func exportToXML(
        annotation: Annotation,
        baseName: String,
        exportFolder: URL,
        includeMetadata: Bool
    ) throws -> URL {
        let fileName = "\(baseName)_annotation.xml"
        let fileURL = exportFolder.appendingPathComponent(fileName)
        
        var xml = """
        <?xml version="1.0" encoding="UTF-8"?>
        <manuscript_annotation>
            <metadata>
                <filename>\(baseName)</filename>
                <created>\(ISO8601DateFormatter().string(from: Date()))</created>
                <status>\(annotation.status.rawValue)</status>
            </metadata>
            
            <esterna>
                <identificazione>
                    <cnmd>\(escapeXML(annotation.cnmd))</cnmd>
                    <natura_descrizione>
                        <recupero>\(annotation.naturaRecupero)</recupero>
                        <scheda_prima_mano>\(annotation.naturaSchedaPrimaMano)</scheda_prima_mano>
                    </natura_descrizione>
                    <stato_pubblicazione>\(escapeXML(annotation.statoPubblicazione))</stato_pubblicazione>
                    <lingue>\(escapeXML(annotation.lingue))</lingue>
                    <alfabeti>\(escapeXML(annotation.alfabeti))</alfabeti>
                </identificazione>
                
                <composizione_materiale>
                    <composito si="\(annotation.compositoSi)" no="\(annotation.compositoNo)"/>
                    <frammento si="\(annotation.frammentoSi)" no="\(annotation.frammentoNo)"/>
                    <altra_forma>
                        <creste>\(annotation.altraFormaCreste)</creste>
                        <farfalla>\(annotation.altraFormaFarfalla)</farfalla>
                        <paravento>\(annotation.altraFormaParavento)</paravento>
                        <ventaglio>\(annotation.altraFormaVentaglio)</ventaglio>
                        <pothi>\(annotation.altraFormaPothi)</pothi>
                        <rotolo>\(annotation.altraFormaRotolo)</rotolo>
                        <altro>\(escapeXML(annotation.altraFormaAltro))</altro>
                    </altra_forma>
                </composizione_materiale>
                
                <palinsesto si="\(annotation.palinsestoSi)" no="\(annotation.palinsestoNo)">
                    <tipologia integrale="\(annotation.tipologiaIntegrale)" parziale="\(annotation.tipologiaParziale)"/>
                    <carte>\(escapeXML(annotation.tipologiaCarte))</carte>
                </palinsesto>
                
                <datazione>
                    <formato aaaa="\(annotation.formatoDataAAAA)" aaaa_aaaa="\(annotation.formatoDataAAAAAAAA)" 
                             aaaa_mm_gg="\(annotation.formatoDataAAAAMMGG)" aaaa_mm="\(annotation.formatoDataAAAAMM)"/>
                    <anno>\(escapeXML(annotation.dataAnno))</anno>
                    <mese>\(escapeXML(annotation.dataMese))</mese>
                    <giorno>\(escapeXML(annotation.dataGiorno))</giorno>
                    <tipo espressa="\(annotation.tipoDataEspressa)" desumibile="\(annotation.tipoDataDesumibile)" stimata="\(annotation.tipoDataStimata)"/>
                </datazione>
                
                <materia>
                    <membranaceo>\(annotation.materiaMembranaceo)</membranaceo>
                    <cartaceo>\(annotation.materiaCartaceo)</cartaceo>
                    <misto>\(annotation.materiaMisto)</misto>
                    <papiraceo>\(annotation.materiaPapiraceo)</papiraceo>
                    <altro_supporto>\(annotation.materiaAltroSupporto)</altro_supporto>
                    <descrizione>\(escapeXML(annotation.materiaDescrizione))</descrizione>
                </materia>
                
                <consistenza>
                    <numero_carte>\(escapeXML(annotation.numeroCarte))</numero_carte>
                    <guardie_iniziali>\(escapeXML(annotation.guardieIniziali))</guardie_iniziali>
                    <corpo>\(escapeXML(annotation.corpo))</corpo>
                    <guardie_finali>\(escapeXML(annotation.guardieFinali))</guardie_finali>
                    <mancanze>\(escapeXML(annotation.mancanze))</mancanze>
                </consistenza>
            </esterna>
            
            <interna>
                <identificazione_testo>
                    <posizione>\(escapeXML(annotation.internaPosizioneEsternaInterna))</posizione>
                    <carta>\(escapeXML(annotation.internaCarta))</carta>
                    <testo_autografato>\(annotation.testoAutografato)</testo_autografato>
                    <tipologia cartografia="\(annotation.tipologiaCartografia)" decorato="\(annotation.tipologiaDecorato)" musicato="\(annotation.tipologiaMusicato)"/>
                    <alfabeto>\(escapeXML(annotation.internaAlfabeto))</alfabeto>
                </identificazione_testo>
                
                <titoli>
                    <titolo_elaborato>\(escapeXML(annotation.titoloElaborato))</titolo_elaborato>
                    <tipologia_titolo presente="\(annotation.tipologiaTitoloPresente)" aggiunto="\(annotation.tipologiaTitoloAggiunto)" identificato="\(annotation.tipologiaTitoloIdentificato)"/>
                    <titolo>\(escapeXML(annotation.internaTitolo))</titolo>
                    <carta>\(escapeXML(annotation.internaCarta2))</carta>
                    <note>\(escapeXML(annotation.internaNote2))</note>
                </titoli>
            </interna>
        </manuscript_annotation>
        """
        
        try xml.write(to: fileURL, atomically: true, encoding: .utf8)
        return fileURL
    }
    
    // MARK: - TEI MS Export
    
    private func exportToTEIMS(
        annotation: Annotation,
        baseName: String,
        exportFolder: URL,
        includeMetadata: Bool
    ) throws -> URL {
        let fileName = "\(baseName)_tei.xml"
        let fileURL = exportFolder.appendingPathComponent(fileName)
        
        let teiXML = """
        <?xml version="1.0" encoding="UTF-8"?>
        <?xml-model href="https://raw.githubusercontent.com/msDesc/consolidated-tei-schema/master/msdesc.rng" type="application/xml" schematypens="http://relaxng.org/ns/structure/1.0"?>
        <TEI xmlns="http://www.tei-c.org/ns/1.0">
            <teiHeader>
                <fileDesc>
                    <titleStmt>
                        <title>Manuscript Description: \(escapeXML(baseName))</title>
                    </titleStmt>
                    <publicationStmt>
                        <publisher>Manuscript Archive App</publisher>
                        <date when="\(ISO8601DateFormatter().string(from: Date()))"/>
                    </publicationStmt>
                    <sourceDesc>
                        <msDesc>
                            <msIdentifier>
                                <idno type="CNMD">\(escapeXML(annotation.cnmd))</idno>
                            </msIdentifier>
                            
                            <physDesc>
                                <objectDesc>
                                    <supportDesc>
                                        <support>
                                            <material>\(getMaterialForTEI(annotation: annotation))</material>
                                        </support>
                                        <extent>
                                            <measure type="leaves">\(escapeXML(annotation.numeroCarte))</measure>
                                        </extent>
                                        <foliation>\(escapeXML(annotation.corpo))</foliation>
                                    </supportDesc>
                                </objectDesc>
                                
                                <scriptDesc>
                                    <scriptNote>
                                        <lang>\(escapeXML(annotation.lingue))</lang>
                                    </scriptNote>
                                </scriptDesc>
                            </physDesc>
                            
                            <history>
                                <origin>
                                    <origDate>\(escapeXML(annotation.dataAnno))</origDate>
                                </origin>
                            </history>
                            
                            <additional>
                                <adminInfo>
                                    <recordHist>
                                        <source>
                                            <p>Created by Manuscript Archive App</p>
                                            <p>Status: \(annotation.status.rawValue)</p>
                                        </source>
                                    </recordHist>
                                </adminInfo>
                            </additional>
                        </msDesc>
                    </sourceDesc>
                </fileDesc>
            </teiHeader>
            
            <text>
                <body>
                    <div type="interna">
                        <head>\(escapeXML(annotation.internaTitolo))</head>
                        <p>\(escapeXML(annotation.titoloElaborato))</p>
                    </div>
                </body>
            </text>
        </TEI>
        """
        
        try teiXML.write(to: fileURL, atomically: true, encoding: .utf8)
        return fileURL
    }
    
    private func getMaterialForTEI(annotation: Annotation) -> String {
        if annotation.materiaMembranaceo { return "parchment" }
        if annotation.materiaCartaceo { return "paper" }
        if annotation.materiaMisto { return "mixed" }
        if annotation.materiaPapiraceo { return "papyrus" }
        return "unknown"
    }
    
    private func escapeXML(_ string: String) -> String {
        return string
            .replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
            .replacingOccurrences(of: "\"", with: "&quot;")
            .replacingOccurrences(of: "'", with: "&apos;")
    }
}
