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

// MARK: - Esterna Section (External Description) - Simplified
struct EsternaFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Header
            Text("DESCRIZIONE ESTERNA")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            // Section 1: Identificazione del manoscritto
            section1IdentificazioneView
            
            Divider()
                .background(Color.gray.opacity(0.3))
            
            // Section 2: Datazione
            section2DatazioneView
        }
    }
    
    // MARK: - Section 1: Identificazione del manoscritto
    private var section1IdentificazioneView: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("1. Identificazione del manoscritto")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .italic()
            
            VStack(alignment: .leading, spacing: 12) {
                // CNMD
                FormTextField(
                    label: "CNMD",
                    placeholder: "Codice identificativo...",
                    text: $annotation.cnmd,
                    isRequired: true
                )
                
                // Lingue
                FormTextField(
                    label: "Lingue",
                    placeholder: "Lingue del manoscritto...",
                    text: $annotation.lingue
                )
            }
            .padding(.leading, 16)
        }
    }
    
    // MARK: - Section 2: Datazione
    private var section2DatazioneView: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("2. Datazione")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .italic()
            
            VStack(alignment: .leading, spacing: 20) {
                // Data del manoscritto - Formato data
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 4) {
                        Text("Data del manoscritto")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        Text("*")
                            .foregroundColor(AppColors.pinkAccent)
                    }
                    .padding(.leading, 16)
                    
                    // Formato data
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Formato data*:")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(AppColors.secondaryText)
                        
                        VStack(alignment: .leading, spacing: 6) {
                            FormCheckbox(label: "AAAA", isChecked: $annotation.formatoDataAAAA)
                            FormCheckbox(label: "AAAA-AAAA", isChecked: $annotation.formatoDataAAAAAAAA)
                            FormCheckbox(label: "AAAA-MM-GG", isChecked: $annotation.formatoDataAAAAMMGG)
                            FormCheckbox(label: "AAAA-MM", isChecked: $annotation.formatoDataAAAAMM)
                        }
                        .padding(.leading, 20)
                        
                        // Dynamic date input fields based on selected format
                        if annotation.formatoDataAAAA || annotation.formatoDataAAAAAAAA || 
                           annotation.formatoDataAAAAMMGG || annotation.formatoDataAAAAMM {
                            
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Numero*:")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(AppColors.secondaryText)
                                
                                // AAAA - Single year
                                if annotation.formatoDataAAAA {
                                    HStack(spacing: 12) {
                                        dateInputBox(label: "Anno", placeholder: "AAAA", text: $annotation.dataAnno)
                                    }
                                }
                                
                                // AAAA-AAAA - Year range
                                if annotation.formatoDataAAAAAAAA {
                                    HStack(spacing: 12) {
                                        dateInputBox(label: "Anno (da)", placeholder: "AAAA", text: $annotation.dataAnno)
                                        dateInputBox(label: "Anno (a)", placeholder: "AAAA", text: $annotation.dataAnno2)
                                    }
                                }
                                
                                // AAAA-MM-GG - Full date
                                if annotation.formatoDataAAAAMMGG {
                                    HStack(spacing: 12) {
                                        dateInputBox(label: "Anno", placeholder: "AAAA", text: $annotation.dataAnno)
                                        dateInputBox(label: "Mese", placeholder: "MM", text: $annotation.dataMese, width: 80)
                                        dateInputBox(label: "Giorno", placeholder: "GG", text: $annotation.dataGiorno, width: 80)
                                    }
                                }
                                
                                // AAAA-MM - Year and month
                                if annotation.formatoDataAAAAMM {
                                    HStack(spacing: 12) {
                                        dateInputBox(label: "Anno", placeholder: "AAAA", text: $annotation.dataAnno)
                                        dateInputBox(label: "Mese", placeholder: "MM", text: $annotation.dataMese, width: 100)
                                    }
                                }
                            }
                            .padding(.top, 12)
                            .padding(.leading, 20)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                            .animation(.easeInOut(duration: 0.2), value: annotation.formatoDataAAAA)
                            .animation(.easeInOut(duration: 0.2), value: annotation.formatoDataAAAAAAAA)
                            .animation(.easeInOut(duration: 0.2), value: annotation.formatoDataAAAAMMGG)
                            .animation(.easeInOut(duration: 0.2), value: annotation.formatoDataAAAAMM)
                        }
                    }
                    .padding(.leading, 32)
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
                .padding(.leading, 16)
                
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
                .padding(.leading, 16)
            }
        }
    }
    
    // MARK: - Helper: Date Input Box
    private func dateInputBox(label: String, placeholder: String, text: Binding<String>, width: CGFloat? = nil) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(AppColors.secondaryText)
            
            TextField(placeholder, text: text)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(AppColors.primaryText)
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

// MARK: - Interna Section (Internal Description) - Simplified
struct InternaFormView: View {
    @Binding var annotation: Annotation
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Header
            Text("DESCRIZIONE INTERNA")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            // Section 1: Identificazione generale del testo
            section1IdentificazioneView
            
            Divider()
                .background(Color.gray.opacity(0.3))
            
            // Section 2: Titoli
            section2TitoliView
            
            Divider()
                .background(Color.gray.opacity(0.3))
            
            // Section 3: Incipit
            section3IncipitView
        }
    }
    
    // MARK: - Section 1: Identificazione generale del testo
    private var section1IdentificazioneView: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("1. Identificazione generale del testo")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .italic()
            
            VStack(alignment: .leading, spacing: 12) {
                // Posizione
                FormTextField(
                    label: "Posizione",
                    placeholder: "Inserisci posizione...",
                    text: $annotation.internaCarta,
                    isRequired: true
                )
                
                // Testo autografato
                VStack(alignment: .leading, spacing: 8) {
                    Text("testo autografato")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(AppColors.primaryText)
                    
                    VStack(alignment: .leading, spacing: 6) {
                        FormCheckbox(label: "SI", isChecked: $annotation.testoAutografatoSi)
                        FormCheckbox(label: "NO", isChecked: $annotation.testoAutografatoNo)
                    }
                    .padding(.leading, 20)
                }
            }
            .padding(.leading, 16)
        }
    }
    
    // MARK: - Section 2: Titoli
    private var section2TitoliView: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("2. Titoli")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .italic()
            
            VStack(alignment: .leading, spacing: 12) {
                // Titolo non elaborato
                VStack(alignment: .leading, spacing: 8) {
                    Text("Titolo non elaborato:")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(AppColors.primaryText)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        // tipologia titolo
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 4) {
                                Text("tipologia titolo")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(AppColors.secondaryText)
                                Text("*")
                                    .foregroundColor(AppColors.pinkAccent)
                            }
                            
                            FormCheckbox(label: "Presente", isChecked: $annotation.tipologiaTitoloPresente)
                                .padding(.leading, 20)
                            
                            // Titolo field
                            FormTextField(
                                label: "Titolo",
                                placeholder: "Inserisci titolo...",
                                text: $annotation.internaTitolo,
                                isRequired: true
                            )
                            .padding(.leading, 32)
                        }
                    }
                    .padding(.leading, 16)
                }
            }
            .padding(.leading, 16)
        }
    }
    
    // MARK: - Section 3: Incipit
    private var section3IncipitView: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("3. Incipit")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.primaryText)
                .italic()
            
            VStack(alignment: .leading, spacing: 16) {
                // Incipit label
                Text("Incipit")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.primaryText)
                
                // Tipo
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 4) {
                        Text("Tipo")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppColors.primaryText)
                        Text("*")
                            .foregroundColor(AppColors.pinkAccent)
                    }
                    
                    VStack(alignment: .leading, spacing: 6) {
                        FormCheckbox(label: "Argomento", isChecked: $annotation.incipitArgomento)
                        FormCheckbox(label: "Commento", isChecked: $annotation.incipitCommento)
                        FormCheckbox(label: "Glossa", isChecked: $annotation.incipitGlossa)
                        FormCheckbox(label: "Indice", isChecked: $annotation.incipitIndice)
                        FormCheckbox(label: "Intitolazione", isChecked: $annotation.incipitIntitolazione)
                        FormCheckbox(label: "Introduzione", isChecked: $annotation.incipitIntroduzione)
                        FormCheckbox(label: "Lettera di dedica", isChecked: $annotation.incipitLetteraDedica)
                        FormCheckbox(label: "Prologo", isChecked: $annotation.incipitPrologo)
                    }
                    .padding(.leading, 20)
                }
                .padding(.leading, 16)
                
                // Acefalo
                VStack(alignment: .leading, spacing: 8) {
                    Text("Acefalo:")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(AppColors.primaryText)
                    
                    VStack(alignment: .leading, spacing: 6) {
                        FormCheckbox(label: "Si", isChecked: $annotation.acefaloSi)
                        FormCheckbox(label: "No", isChecked: $annotation.acefaloNo)
                    }
                    .padding(.leading, 20)
                }
                
                // Trascrizione
                FormTextField(
                    label: "Trascrizione",
                    placeholder: "Inserisci trascrizione...",
                    text: $annotation.incipitTrascrizione
                )
                .padding(.leading, 16)
            }
            .padding(.leading, 16)
        }
    }
}

#Preview {
    GeneralInfoFormView(annotation: .constant(Annotation()))
        .padding()
        .background(AppColors.pageBackground)
}

