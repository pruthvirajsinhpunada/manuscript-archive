//
//  Annotation.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

enum AnnotationTab: String, CaseIterable {
    case esterna = "Esterna"
    case interna = "Interna"
    
    var icon: String {
        switch self {
        case .esterna: return "square.stack.3d.up"
        case .interna: return "doc.text.magnifyingglass"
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
    var status: AnnotationStatus
    
    // General section (0. Scheda di Censimento)
    var siglaCompilatore: String
    var numeroScheda: String
    var numeroFogliAggiunti: String
    
    // Esterna Page 1 - Identificazione del manoscritto
    var cnmd: String
    var naturaRecupero: Bool
    var naturaSchedaPrimaMano: Bool
    var statoPubblicazione: String
    var lingue: String
    var alfabeti: String
    
    // Interna Page 1 - Identificazione generale del testo
    var internaPosizioneEsternaInterna: String
    var internaCarta: String
    var testoAutografato: Bool
    var testoAutografatoSi: Bool
    var testoAutografatoNo: Bool
    var tipologiaCartografia: Bool
    var tipologiaDecorato: Bool
    var tipologiaMusicato: Bool
    var linguaAramaico: Bool
    var linguaArabo: Bool
    var linguaTedesco: Bool
    var linguaEbraico: Bool
    var linguaInglese: Bool
    var linguaEtiopico: Bool
    var internaAlfabeto: String
    
    // Interna Section 3 - Incipit
    var incipitArgomento: Bool
    var incipitCommento: Bool
    var incipitGlossa: Bool
    var incipitIndice: Bool
    var incipitIntitolazione: Bool
    var incipitIntroduzione: Bool
    var incipitLetteraDedica: Bool
    var incipitPrologo: Bool
    var acefaloSi: Bool
    var acefaloNo: Bool
    var incipitTrascrizione: String
    
    // Esterna Page 2 - Composizione materiale
    var compositoSi: Bool
    var compositoNo: Bool
    var frammentoSi: Bool
    var frammentoNo: Bool
    var altraFormaCreste: Bool
    var altraFormaFarfalla: Bool
    var altraFormaParavento: Bool
    var altraFormaVentaglio: Bool
    var altraFormaPothi: Bool
    var altraFormaRotolo: Bool
    var altraFormaAltro: String
    var partiStampaPosizione: String
    var partiStampaDescrizione: String
    var bidSbn: String
    var urlSbn: String
    var noteSezione2: String
    
    // Interna Page 2 - Titoli
    var titoloElaborato: String
    var tipologiaTitoloPresente: Bool
    var tipologiaTitoloAggiunto: Bool
    var tipologiaTitoloIdentificato: Bool
    var internaTitolo: String
    var internaCarta2: String
    var internaNote2: String
    
    // Esterna & Interna Page 3 - Composizione materiale (Palinsesto)
    var palinsestoSi: Bool
    var palinsestoNo: Bool
    var tipologiaIntegrale: Bool
    var tipologiaParziale: Bool
    var tipologiaCarte: String
    var immagineSezione3: String
    var noteSezione3: String
    
    // Esterna & Interna Page 4 - Datazione
    var formatoDataAAAA: Bool
    var formatoDataAAAAAAAA: Bool
    var formatoDataAAAAMMGG: Bool
    var formatoDataAAAAMM: Bool
    // Date values for the selected format
    var dataAnno: String
    var dataAnno2: String  // for AAAA-AAAA range
    var dataMese: String
    var dataGiorno: String
    var tipoDataEspressa: Bool
    var tipoDataDesumibile: Bool
    var tipoDataStimata: Bool
    var eraCristiana: Bool
    var eraBizantina: Bool
    var eraFondazioneRoma: Bool
    var eraDiocleziano: Bool
    var eraEgira: Bool
    var formulazioneDatazione: String
    var posizioneSezione4: String
    var immagineSezione4: String
    var noteSezione4: String
    
    // Esterna & Interna Page 5 - Materia
    var materiaMembranaceo: Bool
    var materiaCartaceo: Bool
    var materiaMisto: Bool
    var materiaPapiraceo: Bool
    var materiaAltroSupporto: Bool
    var materiaDescrizione: String
    var guardiaMateria: String
    var immagineSezione5: String
    var noteSezione5: String
    
    // Esterna & Interna Page 6 - Consistenza
    var numeroCarte: String
    var guardieIniziali: String
    var corpo: String
    var guardieFinali: String
    var mancanze: String
    var partiStampaSezione6: String
    var frammentiInSituPosizione: String
    var carteBrachetta: Bool
    var carteCartaDiGuardia: Bool
    var carteLegatura: Bool
    var carteOffset: Bool
    var carteRinforzoDorso: Bool
    var noteSezione6: String
    
    init(
        id: UUID = UUID(),
        status: AnnotationStatus = .draft,
        siglaCompilatore: String = "",
        numeroScheda: String = "",
        numeroFogliAggiunti: String = "",
        cnmd: String = "",
        naturaRecupero: Bool = false,
        naturaSchedaPrimaMano: Bool = false,
        statoPubblicazione: String = "",
        lingue: String = "",
        alfabeti: String = "",
        internaPosizioneEsternaInterna: String = "",
        internaCarta: String = "",
        testoAutografato: Bool = false,
        testoAutografatoSi: Bool = false,
        testoAutografatoNo: Bool = false,
        tipologiaCartografia: Bool = false,
        tipologiaDecorato: Bool = false,
        tipologiaMusicato: Bool = false,
        linguaAramaico: Bool = false,
        linguaArabo: Bool = false,
        linguaTedesco: Bool = false,
        linguaEbraico: Bool = false,
        linguaInglese: Bool = false,
        linguaEtiopico: Bool = false,
        internaAlfabeto: String = "",
        incipitArgomento: Bool = false,
        incipitCommento: Bool = false,
        incipitGlossa: Bool = false,
        incipitIndice: Bool = false,
        incipitIntitolazione: Bool = false,
        incipitIntroduzione: Bool = false,
        incipitLetteraDedica: Bool = false,
        incipitPrologo: Bool = false,
        acefaloSi: Bool = false,
        acefaloNo: Bool = false,
        incipitTrascrizione: String = "",
        compositoSi: Bool = false,
        compositoNo: Bool = false,
        frammentoSi: Bool = false,
        frammentoNo: Bool = false,
        altraFormaCreste: Bool = false,
        altraFormaFarfalla: Bool = false,
        altraFormaParavento: Bool = false,
        altraFormaVentaglio: Bool = false,
        altraFormaPothi: Bool = false,
        altraFormaRotolo: Bool = false,
        altraFormaAltro: String = "",
        partiStampaPosizione: String = "",
        partiStampaDescrizione: String = "",
        bidSbn: String = "",
        urlSbn: String = "",
        noteSezione2: String = "",
        titoloElaborato: String = "",
        tipologiaTitoloPresente: Bool = false,
        tipologiaTitoloAggiunto: Bool = false,
        tipologiaTitoloIdentificato: Bool = false,
        internaTitolo: String = "",
        internaCarta2: String = "",
        internaNote2: String = "",
        palinsestoSi: Bool = false,
        palinsestoNo: Bool = false,
        tipologiaIntegrale: Bool = false,
        tipologiaParziale: Bool = false,
        tipologiaCarte: String = "",
        immagineSezione3: String = "",
        noteSezione3: String = "",
        formatoDataAAAA: Bool = false,
        formatoDataAAAAAAAA: Bool = false,
        formatoDataAAAAMMGG: Bool = false,
        formatoDataAAAAMM: Bool = false,
        dataAnno: String = "",
        dataAnno2: String = "",
        dataMese: String = "",
        dataGiorno: String = "",
        tipoDataEspressa: Bool = false,
        tipoDataDesumibile: Bool = false,
        tipoDataStimata: Bool = false,
        eraCristiana: Bool = false,
        eraBizantina: Bool = false,
        eraFondazioneRoma: Bool = false,
        eraDiocleziano: Bool = false,
        eraEgira: Bool = false,
        formulazioneDatazione: String = "",
        posizioneSezione4: String = "",
        immagineSezione4: String = "",
        noteSezione4: String = "",
        materiaMembranaceo: Bool = false,
        materiaCartaceo: Bool = false,
        materiaMisto: Bool = false,
        materiaPapiraceo: Bool = false,
        materiaAltroSupporto: Bool = false,
        materiaDescrizione: String = "",
        guardiaMateria: String = "",
        immagineSezione5: String = "",
        noteSezione5: String = "",
        numeroCarte: String = "",
        guardieIniziali: String = "",
        corpo: String = "",
        guardieFinali: String = "",
        mancanze: String = "",
        partiStampaSezione6: String = "",
        frammentiInSituPosizione: String = "",
        carteBrachetta: Bool = false,
        carteCartaDiGuardia: Bool = false,
        carteLegatura: Bool = false,
        carteOffset: Bool = false,
        carteRinforzoDorso: Bool = false,
        noteSezione6: String = ""
    ) {
        self.id = id
        self.status = status
        self.siglaCompilatore = siglaCompilatore
        self.numeroScheda = numeroScheda
        self.numeroFogliAggiunti = numeroFogliAggiunti
        self.cnmd = cnmd
        self.naturaRecupero = naturaRecupero
        self.naturaSchedaPrimaMano = naturaSchedaPrimaMano
        self.statoPubblicazione = statoPubblicazione
        self.lingue = lingue
        self.alfabeti = alfabeti
        self.internaPosizioneEsternaInterna = internaPosizioneEsternaInterna
        self.internaCarta = internaCarta
        self.testoAutografato = testoAutografato
        self.testoAutografatoSi = testoAutografatoSi
        self.testoAutografatoNo = testoAutografatoNo
        self.tipologiaCartografia = tipologiaCartografia
        self.tipologiaDecorato = tipologiaDecorato
        self.tipologiaMusicato = tipologiaMusicato
        self.linguaAramaico = linguaAramaico
        self.linguaArabo = linguaArabo
        self.linguaTedesco = linguaTedesco
        self.linguaEbraico = linguaEbraico
        self.linguaInglese = linguaInglese
        self.linguaEtiopico = linguaEtiopico
        self.internaAlfabeto = internaAlfabeto
        self.incipitArgomento = incipitArgomento
        self.incipitCommento = incipitCommento
        self.incipitGlossa = incipitGlossa
        self.incipitIndice = incipitIndice
        self.incipitIntitolazione = incipitIntitolazione
        self.incipitIntroduzione = incipitIntroduzione
        self.incipitLetteraDedica = incipitLetteraDedica
        self.incipitPrologo = incipitPrologo
        self.acefaloSi = acefaloSi
        self.acefaloNo = acefaloNo
        self.incipitTrascrizione = incipitTrascrizione
        self.compositoSi = compositoSi
        self.compositoNo = compositoNo
        self.frammentoSi = frammentoSi
        self.frammentoNo = frammentoNo
        self.altraFormaCreste = altraFormaCreste
        self.altraFormaFarfalla = altraFormaFarfalla
        self.altraFormaParavento = altraFormaParavento
        self.altraFormaVentaglio = altraFormaVentaglio
        self.altraFormaPothi = altraFormaPothi
        self.altraFormaRotolo = altraFormaRotolo
        self.altraFormaAltro = altraFormaAltro
        self.partiStampaPosizione = partiStampaPosizione
        self.partiStampaDescrizione = partiStampaDescrizione
        self.bidSbn = bidSbn
        self.urlSbn = urlSbn
        self.noteSezione2 = noteSezione2
        self.titoloElaborato = titoloElaborato
        self.tipologiaTitoloPresente = tipologiaTitoloPresente
        self.tipologiaTitoloAggiunto = tipologiaTitoloAggiunto
        self.tipologiaTitoloIdentificato = tipologiaTitoloIdentificato
        self.internaTitolo = internaTitolo
        self.internaCarta2 = internaCarta2
        self.internaNote2 = internaNote2
        self.palinsestoSi = palinsestoSi
        self.palinsestoNo = palinsestoNo
        self.tipologiaIntegrale = tipologiaIntegrale
        self.tipologiaParziale = tipologiaParziale
        self.tipologiaCarte = tipologiaCarte
        self.immagineSezione3 = immagineSezione3
        self.noteSezione3 = noteSezione3
        self.formatoDataAAAA = formatoDataAAAA
        self.formatoDataAAAAAAAA = formatoDataAAAAAAAA
        self.formatoDataAAAAMMGG = formatoDataAAAAMMGG
        self.formatoDataAAAAMM = formatoDataAAAAMM
        self.dataAnno = dataAnno
        self.dataAnno2 = dataAnno2
        self.dataMese = dataMese
        self.dataGiorno = dataGiorno
        self.tipoDataEspressa = tipoDataEspressa
        self.tipoDataDesumibile = tipoDataDesumibile
        self.tipoDataStimata = tipoDataStimata
        self.eraCristiana = eraCristiana
        self.eraBizantina = eraBizantina
        self.eraFondazioneRoma = eraFondazioneRoma
        self.eraDiocleziano = eraDiocleziano
        self.eraEgira = eraEgira
        self.formulazioneDatazione = formulazioneDatazione
        self.posizioneSezione4 = posizioneSezione4
        self.immagineSezione4 = immagineSezione4
        self.noteSezione4 = noteSezione4
        self.materiaMembranaceo = materiaMembranaceo
        self.materiaCartaceo = materiaCartaceo
        self.materiaMisto = materiaMisto
        self.materiaPapiraceo = materiaPapiraceo
        self.materiaAltroSupporto = materiaAltroSupporto
        self.materiaDescrizione = materiaDescrizione
        self.guardiaMateria = guardiaMateria
        self.immagineSezione5 = immagineSezione5
        self.noteSezione5 = noteSezione5
        self.numeroCarte = numeroCarte
        self.guardieIniziali = guardieIniziali
        self.corpo = corpo
        self.guardieFinali = guardieFinali
        self.mancanze = mancanze
        self.partiStampaSezione6 = partiStampaSezione6
        self.frammentiInSituPosizione = frammentiInSituPosizione
        self.carteBrachetta = carteBrachetta
        self.carteCartaDiGuardia = carteCartaDiGuardia
        self.carteLegatura = carteLegatura
        self.carteOffset = carteOffset
        self.carteRinforzoDorso = carteRinforzoDorso
        self.noteSezione6 = noteSezione6
    }
}
