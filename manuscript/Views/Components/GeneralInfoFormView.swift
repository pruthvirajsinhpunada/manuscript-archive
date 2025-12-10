//
//  GeneralInfoFormView.swift
//  manuscript
//
//  Created by pruthvirajsinh punada on 09/12/25.
//

import SwiftUI

struct FormTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var isRequired: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                Text(label)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.primaryText)
                
                if isRequired {
                    Text("*")
                        .foregroundColor(AppColors.pinkAccent)
                }
            }
            
            TextField(placeholder, text: $text)
                .font(.system(size: 15))
                .foregroundColor(AppColors.primaryText)
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(Color.white.opacity(0.1))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
        }
    }
}

struct FormTextArea: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var height: CGFloat = 100
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(AppColors.primaryText)
            
            TextEditor(text: $text)
                .font(.system(size: 15))
                .foregroundColor(AppColors.primaryText)
                .scrollContentBackground(.hidden)
                .padding(10)
                .frame(height: height)
                .background(Color.white.opacity(0.1))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
        }
    }
}

struct FormCheckbox: View {
    let label: String
    @Binding var isChecked: Bool
    
    var body: some View {
        Button(action: {
            isChecked.toggle()
        }) {
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 4)
                    .stroke(isChecked ? AppColors.purpleAccent : Color.white.opacity(0.3), lineWidth: 1.5)
                    .frame(width: 20, height: 20)
                    .background(
                        RoundedRectangle(cornerRadius: 4)
                            .fill(isChecked ? AppColors.purpleAccent : Color.clear)
                    )
                    .overlay(
                        isChecked ? Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white) : nil
                    )
                
                Text(label)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(AppColors.primaryText)
            }
        }
    }
}

struct FormCheckboxGroup: View {
    let label: String
    let options: [String]
    @Binding var selectedOptions: [Bool]
    var isRequired: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 4) {
                Text(label)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.primaryText)
                
                if isRequired {
                    Text("*")
                        .foregroundColor(AppColors.pinkAccent)
                }
            }
            
            VStack(alignment: .leading, spacing: 8) {
                ForEach(Array(options.enumerated()), id: \.offset) { index, option in
                    FormCheckbox(label: option, isChecked: $selectedOptions[index])
                }
            }
            .padding(.leading, 20)
        }
    }
}

// MARK: - Date Format Popup
enum DateFormatType: String, CaseIterable {
    case aaaa = "AAAA"
    case aaaaAAAA = "AAAA-AAAA"
    case aaaaMMGG = "AAAA-MM-GG"
    case aaaaMM = "AAAA-MM"
    
    var title: String {
        switch self {
        case .aaaa: return "Data del manoscritto"
        case .aaaaAAAA: return "Data del manoscritto (Intervallo)"
        case .aaaaMMGG: return "Data del manoscritto"
        case .aaaaMM: return "Data del manoscritto"
        }
    }
}

struct DateFormatPopupView: View {
    let formatType: DateFormatType
    @Binding var anno: String
    @Binding var anno2: String
    @Binding var mese: String
    @Binding var giorno: String
    @Binding var isPresented: Bool
    
    var body: some View {
        ZStack {
            // Backdrop
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.spring(response: 0.3)) {
                        isPresented = false
                    }
                }
            
            // Popup Card
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(formatType.title)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                        
                        HStack(spacing: 8) {
                            Text("Formato data")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.white.opacity(0.7))
                            
                            Text(formatType.rawValue)
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(AppColors.purpleAccent)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(AppColors.purpleAccent.opacity(0.2))
                                .cornerRadius(6)
                        }
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        withAnimation(.spring(response: 0.3)) {
                            isPresented = false
                        }
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white.opacity(0.7))
                            .frame(width: 32, height: 32)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                }
                .padding(20)
                .background(
                    LinearGradient(
                        colors: [AppColors.purpleAccent.opacity(0.3), Color.clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                
                Divider().background(Color.white.opacity(0.2))
                
                // Content based on format type
                VStack(spacing: 16) {
                    dateFieldsForFormat
                    
                    // Linee guida link
                    HStack {
                        Image(systemName: "info.circle")
                            .font(.system(size: 12))
                        Text("Linee guida")
                            .font(.system(size: 12, weight: .medium))
                            .underline()
                    }
                    .foregroundColor(AppColors.purpleAccent)
                    .padding(.top, 8)
                }
                .padding(20)
                
                Divider().background(Color.white.opacity(0.2))
                
                // Action buttons
                HStack(spacing: 12) {
                    Button(action: {
                        withAnimation(.spring(response: 0.3)) {
                            isPresented = false
                        }
                    }) {
                        Text("Annulla")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white.opacity(0.8))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(10)
                    }
                    
                    Button(action: {
                        withAnimation(.spring(response: 0.3)) {
                            isPresented = false
                        }
                    }) {
                        Text("Conferma")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(
                                LinearGradient(
                                    colors: [AppColors.purpleAccent, AppColors.pinkAccent],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(10)
                    }
                }
                .padding(20)
            }
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(red: 0.12, green: 0.12, blue: 0.18))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
            )
            .shadow(color: .black.opacity(0.5), radius: 30, x: 0, y: 15)
            .padding(.horizontal, 30)
            .transition(.asymmetric(
                insertion: .scale(scale: 0.9).combined(with: .opacity),
                removal: .scale(scale: 0.95).combined(with: .opacity)
            ))
        }
    }
    
    @ViewBuilder
    private var dateFieldsForFormat: some View {
        switch formatType {
        case .aaaa:
            // Just Anno
            HStack(spacing: 16) {
                dateFieldBox(label: "Anno", placeholder: "AAAA", text: $anno)
            }
            
        case .aaaaAAAA:
            // Anno range
            HStack(spacing: 16) {
                dateFieldBox(label: "Anno (da)", placeholder: "AAAA", text: $anno)
                dateFieldBox(label: "Anno (a)", placeholder: "AAAA", text: $anno2)
            }
            
        case .aaaaMMGG:
            // Full date
            HStack(spacing: 12) {
                dateFieldBox(label: "Anno", placeholder: "AAAA", text: $anno)
                dateFieldBox(label: "Mese", placeholder: "MM", text: $mese, width: 70)
                dateFieldBox(label: "Giorno", placeholder: "GG", text: $giorno, width: 70)
            }
            
        case .aaaaMM:
            // Year and Month
            HStack(spacing: 16) {
                dateFieldBox(label: "Anno", placeholder: "AAAA", text: $anno)
                dateFieldBox(label: "Mese", placeholder: "MM", text: $mese, width: 100)
            }
        }
    }
    
    private func dateFieldBox(label: String, placeholder: String, text: Binding<String>, width: CGFloat? = nil) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
            
            TextField(placeholder, text: text)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
                .padding(.horizontal, 12)
                .padding(.vertical, 12)
                .frame(width: width)
                .background(Color.white.opacity(0.1))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(AppColors.purpleAccent.opacity(0.5), lineWidth: 1)
                )
        }
    }
}

// MARK: - General Section
struct GeneralInfoFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Scheda di Censimento dei Manoscritti")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            VStack(spacing: 16) {
                FormTextField(
                    label: "0. Sigla del compilatore",
                    placeholder: "Inserisci sigla...",
                    text: $annotation.siglaCompilatore,
                    isRequired: true
                )
                
                FormTextField(
                    label: "Numero scheda",
                    placeholder: "Numero della scheda...",
                    text: $annotation.numeroScheda
                )
                
                FormTextField(
                    label: "Numero fogli aggiunti",
                    placeholder: "Numero fogli...",
                    text: $annotation.numeroFogliAggiunti
                )
            }
        }
    }
}

// MARK: - Page Selector Component (Static Design)
struct PageSelectorView: View {
    @Binding var selectedPage: Int
    let pageCount: Int
    
    // Section titles for each page
    private let pageTitles: [String] = [
        "Identificazione",
        "Composizione",
        "Palinsesto",
        "Datazione",
        "Materia",
        "Consistenza"
    ]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(1...pageCount, id: \.self) { page in
                    Button(action: {
                        selectedPage = page
                    }) {
                        Text(pageTitles[safe: page - 1] ?? "Page \(page)")
                            .font(.system(size: 13, weight: selectedPage == page ? .bold : .medium))
                            .foregroundColor(selectedPage == page ? .white : .white.opacity(0.6))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(
                                selectedPage == page
                                    ? LinearGradient(
                                        colors: [AppColors.purpleAccent, AppColors.pinkAccent.opacity(0.8)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                    : LinearGradient(
                                        colors: [Color.white.opacity(0.08), Color.white.opacity(0.08)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                            )
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .stroke(
                                        selectedPage == page 
                                            ? Color.white.opacity(0.3) 
                                            : Color.white.opacity(0.1),
                                        lineWidth: 1
                                    )
                            )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 4)
            .padding(.vertical, 4)
        }
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.black.opacity(0.3))
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
    }
}

// Safe array access extension
extension Array {
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

// MARK: - Esterna Section (External Description) with 6 pages
struct EsternaFormView: View {
    @Binding var annotation: Annotation
    @State private var selectedPage: Int = 1
    @State private var showDatePopup: Bool = false
    @State private var selectedDateFormat: DateFormatType = .aaaa
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("Esterna (External Description)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.primaryText)
                
                // Page selector
                PageSelectorView(selectedPage: $selectedPage, pageCount: 6)
                
                Divider()
                    .background(Color.white.opacity(0.2))
                
                // Page content
                esternaPageContent
            }
            
            // Date format popup overlay
            if showDatePopup {
                DateFormatPopupView(
                    formatType: selectedDateFormat,
                    anno: $annotation.dataAnno,
                    anno2: $annotation.dataAnno2,
                    mese: $annotation.dataMese,
                    giorno: $annotation.dataGiorno,
                    isPresented: $showDatePopup
                )
            }
        }
    }
    
    @ViewBuilder
    private var esternaPageContent: some View {
        switch selectedPage {
        case 1:
            VStack(alignment: .leading, spacing: 16) {
                Text("1. Identificazione del manoscritto")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(AppColors.primaryText)
                    .italic()
                
                FormTextField(label: "CNMD", placeholder: "Codice identificativo...", text: $annotation.cnmd, isRequired: true)
                
                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 4) {
                        Text("Natura della descrizione")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        Text("*")
                            .foregroundColor(AppColors.pinkAccent)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        FormCheckbox(label: "Recupero", isChecked: $annotation.naturaRecupero)
                        FormCheckbox(label: "Scheda di prima mano", isChecked: $annotation.naturaSchedaPrimaMano)
                    }
                    .padding(.leading, 20)
                }
                
                FormTextField(label: "Stato di pubblicazione", placeholder: "Stato pubblicazione...", text: $annotation.statoPubblicazione)
                FormTextField(label: "Lingue", placeholder: "Lingue del manoscritto...", text: $annotation.lingue)
                FormTextField(label: "Alfabeti", placeholder: "Alfabeti utilizzati...", text: $annotation.alfabeti)
            }
        case 2:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("2. Composizione materiale")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Composito
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Text("Composito")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        HStack(spacing: 20) {
                            FormCheckbox(label: "Sì", isChecked: $annotation.compositoSi)
                            FormCheckbox(label: "No", isChecked: $annotation.compositoNo)
                        }
                        .padding(.leading, 20)
                    }
                    
                    // Frammento
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Text("Frammento")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        HStack(spacing: 20) {
                            FormCheckbox(label: "Sì", isChecked: $annotation.frammentoSi)
                            FormCheckbox(label: "No", isChecked: $annotation.frammentoNo)
                        }
                        .padding(.leading, 20)
                    }
                    
                    // Altra forma
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Altra forma:")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "A creste", isChecked: $annotation.altraFormaCreste)
                            FormCheckbox(label: "A farfalla", isChecked: $annotation.altraFormaFarfalla)
                            FormCheckbox(label: "A paravento", isChecked: $annotation.altraFormaParavento)
                            FormCheckbox(label: "A ventaglio", isChecked: $annotation.altraFormaVentaglio)
                            FormCheckbox(label: "Pothi", isChecked: $annotation.altraFormaPothi)
                            FormCheckbox(label: "Rotolo", isChecked: $annotation.altraFormaRotolo)
                            FormTextField(label: "Altro", placeholder: "Specificare...", text: $annotation.altraFormaAltro)
                        }
                        .padding(.leading, 20)
                    }
                    
                    Divider().background(Color.white.opacity(0.2))
                    
                    // Parti a stampa
                    Text("Parti a stampa")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                    
                    FormTextField(label: "Posizione", placeholder: "Posizione...", text: $annotation.partiStampaPosizione)
                    FormTextField(label: "Descrizione", placeholder: "Descrizione...", text: $annotation.partiStampaDescrizione)
                    FormTextField(label: "BID SBN", placeholder: "BID SBN...", text: $annotation.bidSbn)
                    FormTextField(label: "URL SBN", placeholder: "URL SBN...", text: $annotation.urlSbn)
                    FormTextArea(label: "Note alla sezione 2", placeholder: "Note aggiuntive...", text: $annotation.noteSezione2, height: 100)
                }
            }
        case 3:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("3. Composizione materiale")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Palinsesto
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Palinsesto")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        HStack(spacing: 20) {
                            FormCheckbox(label: "Sì", isChecked: $annotation.palinsestoSi)
                            FormCheckbox(label: "No", isChecked: $annotation.palinsestoNo)
                        }
                        .padding(.leading, 20)
                    }
                    
                    // Tipologia
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tipologia")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Integrale", isChecked: $annotation.tipologiaIntegrale)
                            HStack(spacing: 8) {
                                FormCheckbox(label: "Parziale", isChecked: $annotation.tipologiaParziale)
                                if annotation.tipologiaParziale {
                                    TextField("carte...", text: $annotation.tipologiaCarte)
                                        .font(.system(size: 14))
                                        .foregroundColor(AppColors.primaryText)
                                        .padding(8)
                                        .background(Color.white.opacity(0.1))
                                        .cornerRadius(6)
                                }
                            }
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextField(label: "Immagine", placeholder: "Riferimento immagine...", text: $annotation.immagineSezione3)
                    FormTextArea(label: "Note alla sezione 3", placeholder: "Note aggiuntive...", text: $annotation.noteSezione3, height: 100)
                }
            }
        case 4:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("4. Datazione")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Data del manoscritto - Formato data
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 4) {
                            Text("Data del manoscritto - Formato data")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        
                        // Interactive date format buttons
                        VStack(spacing: 8) {
                            dateFormatButton(
                                format: .aaaa, 
                                isSelected: annotation.formatoDataAAAA,
                                value: annotation.dataAnno.isEmpty ? nil : annotation.dataAnno
                            ) {
                                annotation.formatoDataAAAA = true
                                annotation.formatoDataAAAAAAAA = false
                                annotation.formatoDataAAAAMMGG = false
                                annotation.formatoDataAAAAMM = false
                                selectedDateFormat = .aaaa
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                            
                            dateFormatButton(
                                format: .aaaaAAAA,
                                isSelected: annotation.formatoDataAAAAAAAA,
                                value: (annotation.dataAnno.isEmpty || annotation.dataAnno2.isEmpty) ? nil : "\(annotation.dataAnno) - \(annotation.dataAnno2)"
                            ) {
                                annotation.formatoDataAAAA = false
                                annotation.formatoDataAAAAAAAA = true
                                annotation.formatoDataAAAAMMGG = false
                                annotation.formatoDataAAAAMM = false
                                selectedDateFormat = .aaaaAAAA
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                            
                            dateFormatButton(
                                format: .aaaaMMGG,
                                isSelected: annotation.formatoDataAAAAMMGG,
                                value: (annotation.dataAnno.isEmpty) ? nil : "\(annotation.dataAnno)-\(annotation.dataMese)-\(annotation.dataGiorno)"
                            ) {
                                annotation.formatoDataAAAA = false
                                annotation.formatoDataAAAAAAAA = false
                                annotation.formatoDataAAAAMMGG = true
                                annotation.formatoDataAAAAMM = false
                                selectedDateFormat = .aaaaMMGG
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                            
                            dateFormatButton(
                                format: .aaaaMM,
                                isSelected: annotation.formatoDataAAAAMM,
                                value: (annotation.dataAnno.isEmpty) ? nil : "\(annotation.dataAnno)-\(annotation.dataMese)"
                            ) {
                                annotation.formatoDataAAAA = false
                                annotation.formatoDataAAAAAAAA = false
                                annotation.formatoDataAAAAMMGG = false
                                annotation.formatoDataAAAAMM = true
                                selectedDateFormat = .aaaaMM
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                        }
                    }
                    
                    // Tipo data
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Text("Tipo data")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Espressa", isChecked: $annotation.tipoDataEspressa)
                            FormCheckbox(label: "Desumibile", isChecked: $annotation.tipoDataDesumibile)
                            FormCheckbox(label: "Stimata", isChecked: $annotation.tipoDataStimata)
                        }
                        .padding(.leading, 20)
                    }
                    
                    // Era
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Era")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Era cristiana", isChecked: $annotation.eraCristiana)
                            FormCheckbox(label: "Era bizantina (del principio del mondo)", isChecked: $annotation.eraBizantina)
                            FormCheckbox(label: "Era della fondazione di Roma", isChecked: $annotation.eraFondazioneRoma)
                            FormCheckbox(label: "Era di Diocleziano o dei Martiri", isChecked: $annotation.eraDiocleziano)
                            FormCheckbox(label: "Egira", isChecked: $annotation.eraEgira)
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextField(label: "Formulazione della datazione", placeholder: "Formulazione...", text: $annotation.formulazioneDatazione)
                    FormTextField(label: "Posizione", placeholder: "Posizione...", text: $annotation.posizioneSezione4)
                    FormTextField(label: "Immagine", placeholder: "Riferimento immagine...", text: $annotation.immagineSezione4)
                    FormTextArea(label: "Note alla sezione 4", placeholder: "Note aggiuntive...", text: $annotation.noteSezione4, height: 100)
                }
            }
        case 5:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("5. Materia")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Corpo del codice - Materia
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Corpo del codice - Materia")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(AppColors.primaryText)
                        
                        HStack(spacing: 4) {
                            Text("Materia")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Membranaceo", isChecked: $annotation.materiaMembranaceo)
                            FormCheckbox(label: "Cartaceo", isChecked: $annotation.materiaCartaceo)
                            FormCheckbox(label: "Misto", isChecked: $annotation.materiaMisto)
                            FormCheckbox(label: "Papiraceo", isChecked: $annotation.materiaPapiraceo)
                            FormCheckbox(label: "Altro supporto", isChecked: $annotation.materiaAltroSupporto)
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextField(label: "Descrizione", placeholder: "Descrizione materia...", text: $annotation.materiaDescrizione)
                    
                    Divider().background(Color.white.opacity(0.2))
                    
                    // Guardia
                    Text("Guardia")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                    FormTextField(label: "Materia", placeholder: "Materia guardia...", text: $annotation.guardiaMateria)
                    FormTextField(label: "Immagine", placeholder: "Riferimento immagine...", text: $annotation.immagineSezione5)
                    FormTextArea(label: "Note alla sezione 5", placeholder: "Note aggiuntive...", text: $annotation.noteSezione5, height: 100)
                }
            }
        case 6:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("6. Consistenza")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    FormTextField(label: "Numero carte", placeholder: "Numero totale carte...", text: $annotation.numeroCarte)
                    FormTextField(label: "Guardie iniziali", placeholder: "Guardie iniziali...", text: $annotation.guardieIniziali)
                    FormTextField(label: "Corpo", placeholder: "Corpo (required)...", text: $annotation.corpo)
                    FormTextField(label: "Guardie finali", placeholder: "Guardie finali...", text: $annotation.guardieFinali)
                    FormTextField(label: "Mancanze", placeholder: "Mancanze...", text: $annotation.mancanze)
                    FormTextField(label: "Parti a stampa", placeholder: "Parti a stampa...", text: $annotation.partiStampaSezione6)
                    
                    Divider().background(Color.white.opacity(0.2))
                    
                    // Frammenti in situ
                    Text("Frammenti in situ")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                    
                    FormTextField(label: "Posizione", placeholder: "Posizione frammenti...", text: $annotation.frammentiInSituPosizione)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Carte")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Brachetta", isChecked: $annotation.carteBrachetta)
                            FormCheckbox(label: "Carta di guardia", isChecked: $annotation.carteCartaDiGuardia)
                            FormCheckbox(label: "Legatura", isChecked: $annotation.carteLegatura)
                            FormCheckbox(label: "Offset", isChecked: $annotation.carteOffset)
                            FormCheckbox(label: "Rinforzo del dorso", isChecked: $annotation.carteRinforzoDorso)
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextArea(label: "Note alla sezione 6", placeholder: "Note aggiuntive...", text: $annotation.noteSezione6, height: 100)
                }
            }
        default:
            EmptyView()
        }
    }
    
    // Helper function for date format buttons
    private func dateFormatButton(format: DateFormatType, isSelected: Bool, value: String?, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                // Format label
                HStack(spacing: 8) {
                    Circle()
                        .stroke(isSelected ? AppColors.purpleAccent : Color.white.opacity(0.3), lineWidth: 2)
                        .frame(width: 18, height: 18)
                        .overlay(
                            Circle()
                                .fill(isSelected ? AppColors.purpleAccent : Color.clear)
                                .frame(width: 10, height: 10)
                        )
                    
                    Text(format.rawValue)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(isSelected ? .white : .white.opacity(0.7))
                }
                
                Spacer()
                
                // Value display or arrow
                if let value = value, !value.isEmpty, isSelected {
                    Text(value)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(AppColors.purpleAccent)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(AppColors.purpleAccent.opacity(0.15))
                        .cornerRadius(6)
                }
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(isSelected ? AppColors.purpleAccent : .white.opacity(0.3))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? AppColors.purpleAccent.opacity(0.15) : Color.white.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelected ? AppColors.purpleAccent.opacity(0.5) : Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Interna Section (Internal Description) with 6 pages
struct InternaFormView: View {
    @Binding var annotation: Annotation
    @State private var selectedPage: Int = 1
    @State private var showDatePopup: Bool = false
    @State private var selectedDateFormat: DateFormatType = .aaaa
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("Interna (Internal Description)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.primaryText)
                
                // Page selector
                PageSelectorView(selectedPage: $selectedPage, pageCount: 6)
                
                Divider()
                    .background(Color.white.opacity(0.2))
                
                // Page content
                internaPageContent
            }
            
            // Date format popup overlay
            if showDatePopup {
                DateFormatPopupView(
                    formatType: selectedDateFormat,
                    anno: $annotation.dataAnno,
                    anno2: $annotation.dataAnno2,
                    mese: $annotation.dataMese,
                    giorno: $annotation.dataGiorno,
                    isPresented: $showDatePopup
                )
            }
        }
    }
    
    @ViewBuilder
    private var internaPageContent: some View {
        switch selectedPage {
        case 1:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("1. Identificazione generale del testo")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Posizione
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Text("Posizione")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        FormTextField(label: "Carta", placeholder: "Numero carta...", text: $annotation.internaCarta)
                    }
                    
                    FormCheckbox(label: "Testo autografato", isChecked: $annotation.testoAutografato)
                    
                    // Tipologie
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tipologie:")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Cartografia", isChecked: $annotation.tipologiaCartografia)
                            FormCheckbox(label: "Decorato", isChecked: $annotation.tipologiaDecorato)
                            FormCheckbox(label: "Musicato", isChecked: $annotation.tipologiaMusicato)
                        }
                        .padding(.leading, 20)
                    }
                    
                    // Lingue utilizzate
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Lingue utilizzate:")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Aramaico", isChecked: $annotation.linguaAramaico)
                            FormCheckbox(label: "Arabo", isChecked: $annotation.linguaArabo)
                            FormCheckbox(label: "Tedesco", isChecked: $annotation.linguaTedesco)
                            FormCheckbox(label: "Ebraico", isChecked: $annotation.linguaEbraico)
                            FormCheckbox(label: "Inglese", isChecked: $annotation.linguaInglese)
                            FormCheckbox(label: "Etiopico", isChecked: $annotation.linguaEtiopico)
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextField(label: "Alfabeto", placeholder: "Alfabeto utilizzato...", text: $annotation.internaAlfabeto)
                }
            }
        case 2:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("2. Titoli")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    FormTextField(label: "Titolo elaborato", placeholder: "Titolo elaborato...", text: $annotation.titoloElaborato)
                    
                    // Titolo non elaborato - tipologia titolo
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Titolo non elaborato")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(AppColors.primaryText)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 4) {
                                Text("Tipologia titolo")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(AppColors.primaryText)
                                Text("*")
                                    .foregroundColor(AppColors.pinkAccent)
                            }
                            VStack(alignment: .leading, spacing: 6) {
                                FormCheckbox(label: "Presente", isChecked: $annotation.tipologiaTitoloPresente)
                                FormCheckbox(label: "Aggiunto", isChecked: $annotation.tipologiaTitoloAggiunto)
                                FormCheckbox(label: "Identificato", isChecked: $annotation.tipologiaTitoloIdentificato)
                            }
                            .padding(.leading, 20)
                        }
                    }
                    
                    FormTextField(label: "Titolo", placeholder: "Titolo...", text: $annotation.internaTitolo, isRequired: true)
                    FormTextField(label: "Carta", placeholder: "Numero carta...", text: $annotation.internaCarta2)
                    FormTextArea(label: "Note", placeholder: "Note aggiuntive...", text: $annotation.internaNote2, height: 100)
                }
            }
        case 3:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("3. Composizione materiale")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Palinsesto
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Palinsesto")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        HStack(spacing: 20) {
                            FormCheckbox(label: "Sì", isChecked: $annotation.palinsestoSi)
                            FormCheckbox(label: "No", isChecked: $annotation.palinsestoNo)
                        }
                        .padding(.leading, 20)
                    }
                    
                    // Tipologia
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tipologia")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Integrale", isChecked: $annotation.tipologiaIntegrale)
                            HStack(spacing: 8) {
                                FormCheckbox(label: "Parziale", isChecked: $annotation.tipologiaParziale)
                                if annotation.tipologiaParziale {
                                    TextField("carte...", text: $annotation.tipologiaCarte)
                                        .font(.system(size: 14))
                                        .foregroundColor(AppColors.primaryText)
                                        .padding(8)
                                        .background(Color.white.opacity(0.1))
                                        .cornerRadius(6)
                                }
                            }
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextField(label: "Immagine", placeholder: "Riferimento immagine...", text: $annotation.immagineSezione3)
                    FormTextArea(label: "Note alla sezione 3", placeholder: "Note aggiuntive...", text: $annotation.noteSezione3, height: 100)
                }
            }
        case 4:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("4. Datazione")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Data del manoscritto - Formato data
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 4) {
                            Text("Data del manoscritto - Formato data")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        
                        // Interactive date format buttons
                        VStack(spacing: 8) {
                            dateFormatButton(
                                format: .aaaa, 
                                isSelected: annotation.formatoDataAAAA,
                                value: annotation.dataAnno.isEmpty ? nil : annotation.dataAnno
                            ) {
                                annotation.formatoDataAAAA = true
                                annotation.formatoDataAAAAAAAA = false
                                annotation.formatoDataAAAAMMGG = false
                                annotation.formatoDataAAAAMM = false
                                selectedDateFormat = .aaaa
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                            
                            dateFormatButton(
                                format: .aaaaAAAA,
                                isSelected: annotation.formatoDataAAAAAAAA,
                                value: (annotation.dataAnno.isEmpty || annotation.dataAnno2.isEmpty) ? nil : "\(annotation.dataAnno) - \(annotation.dataAnno2)"
                            ) {
                                annotation.formatoDataAAAA = false
                                annotation.formatoDataAAAAAAAA = true
                                annotation.formatoDataAAAAMMGG = false
                                annotation.formatoDataAAAAMM = false
                                selectedDateFormat = .aaaaAAAA
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                            
                            dateFormatButton(
                                format: .aaaaMMGG,
                                isSelected: annotation.formatoDataAAAAMMGG,
                                value: (annotation.dataAnno.isEmpty) ? nil : "\(annotation.dataAnno)-\(annotation.dataMese)-\(annotation.dataGiorno)"
                            ) {
                                annotation.formatoDataAAAA = false
                                annotation.formatoDataAAAAAAAA = false
                                annotation.formatoDataAAAAMMGG = true
                                annotation.formatoDataAAAAMM = false
                                selectedDateFormat = .aaaaMMGG
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                            
                            dateFormatButton(
                                format: .aaaaMM,
                                isSelected: annotation.formatoDataAAAAMM,
                                value: (annotation.dataAnno.isEmpty) ? nil : "\(annotation.dataAnno)-\(annotation.dataMese)"
                            ) {
                                annotation.formatoDataAAAA = false
                                annotation.formatoDataAAAAAAAA = false
                                annotation.formatoDataAAAAMMGG = false
                                annotation.formatoDataAAAAMM = true
                                selectedDateFormat = .aaaaMM
                                withAnimation(.spring(response: 0.3)) {
                                    showDatePopup = true
                                }
                            }
                        }
                    }
                    
                    // Tipo data
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 4) {
                            Text("Tipo data")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Espressa", isChecked: $annotation.tipoDataEspressa)
                            FormCheckbox(label: "Desumibile", isChecked: $annotation.tipoDataDesumibile)
                            FormCheckbox(label: "Stimata", isChecked: $annotation.tipoDataStimata)
                        }
                        .padding(.leading, 20)
                    }
                    
                    // Era
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Era")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Era cristiana", isChecked: $annotation.eraCristiana)
                            FormCheckbox(label: "Era bizantina (del principio del mondo)", isChecked: $annotation.eraBizantina)
                            FormCheckbox(label: "Era della fondazione di Roma", isChecked: $annotation.eraFondazioneRoma)
                            FormCheckbox(label: "Era di Diocleziano o dei Martiri", isChecked: $annotation.eraDiocleziano)
                            FormCheckbox(label: "Egira", isChecked: $annotation.eraEgira)
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextField(label: "Formulazione della datazione", placeholder: "Formulazione...", text: $annotation.formulazioneDatazione)
                    FormTextField(label: "Posizione", placeholder: "Posizione...", text: $annotation.posizioneSezione4)
                    FormTextField(label: "Immagine", placeholder: "Riferimento immagine...", text: $annotation.immagineSezione4)
                    FormTextArea(label: "Note alla sezione 4", placeholder: "Note aggiuntive...", text: $annotation.noteSezione4, height: 100)
                }
            }
        case 5:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("5. Materia")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    // Corpo del codice - Materia
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Corpo del codice - Materia")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(AppColors.primaryText)
                        
                        HStack(spacing: 4) {
                            Text("Materia")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppColors.primaryText)
                            Text("*")
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Membranaceo", isChecked: $annotation.materiaMembranaceo)
                            FormCheckbox(label: "Cartaceo", isChecked: $annotation.materiaCartaceo)
                            FormCheckbox(label: "Misto", isChecked: $annotation.materiaMisto)
                            FormCheckbox(label: "Papiraceo", isChecked: $annotation.materiaPapiraceo)
                            FormCheckbox(label: "Altro supporto", isChecked: $annotation.materiaAltroSupporto)
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextField(label: "Descrizione", placeholder: "Descrizione materia...", text: $annotation.materiaDescrizione)
                    
                    Divider().background(Color.white.opacity(0.2))
                    
                    // Guardia
                    Text("Guardia")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                    FormTextField(label: "Materia", placeholder: "Materia guardia...", text: $annotation.guardiaMateria)
                    FormTextField(label: "Immagine", placeholder: "Riferimento immagine...", text: $annotation.immagineSezione5)
                    FormTextArea(label: "Note alla sezione 5", placeholder: "Note aggiuntive...", text: $annotation.noteSezione5, height: 100)
                }
            }
        case 6:
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("6. Consistenza")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .italic()
                    
                    FormTextField(label: "Numero carte", placeholder: "Numero totale carte...", text: $annotation.numeroCarte)
                    FormTextField(label: "Guardie iniziali", placeholder: "Guardie iniziali...", text: $annotation.guardieIniziali)
                    FormTextField(label: "Corpo", placeholder: "Corpo (required)...", text: $annotation.corpo)
                    FormTextField(label: "Guardie finali", placeholder: "Guardie finali...", text: $annotation.guardieFinali)
                    FormTextField(label: "Mancanze", placeholder: "Mancanze...", text: $annotation.mancanze)
                    FormTextField(label: "Parti a stampa", placeholder: "Parti a stampa...", text: $annotation.partiStampaSezione6)
                    
                    Divider().background(Color.white.opacity(0.2))
                    
                    // Frammenti in situ
                    Text("Frammenti in situ")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                    
                    FormTextField(label: "Posizione", placeholder: "Posizione frammenti...", text: $annotation.frammentiInSituPosizione)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Carte")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "Brachetta", isChecked: $annotation.carteBrachetta)
                            FormCheckbox(label: "Carta di guardia", isChecked: $annotation.carteCartaDiGuardia)
                            FormCheckbox(label: "Legatura", isChecked: $annotation.carteLegatura)
                            FormCheckbox(label: "Offset", isChecked: $annotation.carteOffset)
                            FormCheckbox(label: "Rinforzo del dorso", isChecked: $annotation.carteRinforzoDorso)
                        }
                        .padding(.leading, 20)
                    }
                    
                    FormTextArea(label: "Note alla sezione 6", placeholder: "Note aggiuntive...", text: $annotation.noteSezione6, height: 100)
                }
            }
        default:
            EmptyView()
        }
    }
    
    // Helper function for date format buttons
    private func dateFormatButton(format: DateFormatType, isSelected: Bool, value: String?, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                // Format label
                HStack(spacing: 8) {
                    Circle()
                        .stroke(isSelected ? AppColors.purpleAccent : Color.white.opacity(0.3), lineWidth: 2)
                        .frame(width: 18, height: 18)
                        .overlay(
                            Circle()
                                .fill(isSelected ? AppColors.purpleAccent : Color.clear)
                                .frame(width: 10, height: 10)
                        )
                    
                    Text(format.rawValue)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(isSelected ? .white : .white.opacity(0.7))
                }
                
                Spacer()
                
                // Value display or arrow
                if let value = value, !value.isEmpty, isSelected {
                    Text(value)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(AppColors.purpleAccent)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(AppColors.purpleAccent.opacity(0.15))
                        .cornerRadius(6)
                }
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(isSelected ? AppColors.purpleAccent : .white.opacity(0.3))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? AppColors.purpleAccent.opacity(0.15) : Color.white.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelected ? AppColors.purpleAccent.opacity(0.5) : Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    GeneralInfoFormView(annotation: .constant(Annotation()))
        .padding()
        .background(AppColors.pageBackground)
}

