//
//  OllamaService.swift
//  manuscript
//
//  Created by Claude on 10/12/25.
//

import Foundation
import Combine

/// Response structure from Ollama API
struct OllamaResponse: Codable {
    let model: String
    let response: String
    let done: Bool
}

/// Message for chat history
struct ChatMessage: Identifiable, Equatable {
    let id: UUID
    let role: String  // "user" or "assistant"
    let content: String
    let timestamp: Date
    
    init(id: UUID = UUID(), role: String, content: String, timestamp: Date = Date()) {
        self.id = id
        self.role = role
        self.content = content
        self.timestamp = timestamp
    }
}

/// Service for communicating with Ollama AI on the server
class OllamaService: ObservableObject {
    static let shared = OllamaService()
    
    // Server configuration - Using SSH tunnel to Ollama
    // Run: ssh -L 8080:localhost:11434 hack03@131.175.205.58
    // This tunnels Mac port 8080 → VM Ollama port 11434
    private let serverURL = "http://localhost:8080"
    private let model = "mistral"
    
    @Published var isLoading = false
    @Published var chatHistory: [ChatMessage] = []
    
    private init() {
        // Add system context for manuscript analysis
        addSystemContext()
    }
    
    private func addSystemContext() {
        // System prompt to set context for the AI
        let systemPrompt = """
        You are an expert assistant for medieval and Renaissance manuscript analysis. 
        You help scholars annotate, transcribe, and understand historical manuscripts.
        You have knowledge of:
        - Latin and Italian paleography
        - Medieval and Renaissance history
        - TEI XML encoding standards
        - Codicology (study of manuscripts as physical objects)
        - Historical scripts (humanistic, gothic, caroline, etc.)
        
        When analyzing manuscripts, provide detailed scholarly observations.
        Be concise but informative. Use Italian terms where appropriate.
        """
        
        // Store system prompt for context (not displayed in chat)
        self.systemPrompt = systemPrompt
    }
    
    private var systemPrompt: String = ""
    
    /// Send a message to Ollama and get a response
    /// - Parameters:
    ///   - message: User's message
    ///   - context: Optional context about current manuscript
    ///   - completion: Callback with the response or error
    func sendMessage(_ message: String, context: String? = nil, completion: @escaping (Result<String, Error>) -> Void) {
        isLoading = true
        
        // Add user message to history
        let userMessage = ChatMessage(role: "user", content: message)
        DispatchQueue.main.async {
            self.chatHistory.append(userMessage)
        }
        
        // Build prompt with context
        var fullPrompt = systemPrompt + "\n\n"
        
        if let context = context {
            fullPrompt += "Current manuscript context:\n\(context)\n\n"
        }
        
        // Add chat history for context
        for msg in chatHistory.suffix(10) {  // Last 10 messages for context
            fullPrompt += "\(msg.role == "user" ? "User" : "Assistant"): \(msg.content)\n"
        }
        
        fullPrompt += "User: \(message)\nAssistant:"
        
        // Create request
        guard let url = URL(string: "\(serverURL)/api/generate") else {
            isLoading = false
            completion(.failure(NSError(domain: "OllamaService", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.timeoutInterval = 120  // 2 minute timeout for AI responses
        
        let body: [String: Any] = [
            "model": model,
            "prompt": fullPrompt,
            "stream": false
        ]
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body)
        } catch {
            isLoading = false
            completion(.failure(error))
            return
        }
        
        // Send request
        URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
            }
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "OllamaService", code: -2, userInfo: [NSLocalizedDescriptionKey: "No data received"])))
                return
            }
            
            do {
                let response = try JSONDecoder().decode(OllamaResponse.self, from: data)
                let cleanResponse = response.response.trimmingCharacters(in: .whitespacesAndNewlines)
                
                // Add assistant response to history
                let assistantMessage = ChatMessage(role: "assistant", content: cleanResponse)
                DispatchQueue.main.async {
                    self?.chatHistory.append(assistantMessage)
                }
                
                completion(.success(cleanResponse))
            } catch {
                // Try to get raw response for debugging
                if let rawResponse = String(data: data, encoding: .utf8) {
                    print("Raw response: \(rawResponse)")
                }
                completion(.failure(error))
            }
        }.resume()
    }
    
    /// Send message with async/await
    func sendMessage(_ message: String, context: String? = nil) async throws -> String {
        return try await withCheckedThrowingContinuation { continuation in
            sendMessage(message, context: context) { result in
                switch result {
                case .success(let response):
                    continuation.resume(returning: response)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
    
    /// Clear chat history
    func clearHistory() {
        chatHistory.removeAll()
    }
    
    /// Analyze manuscript image description
    func analyzeManuscript(filename: String, collection: String, additionalContext: String = "") async throws -> String {
        let prompt = """
        I'm annotating a manuscript from the \(collection) collection.
        The manuscript file is: \(filename)
        \(additionalContext.isEmpty ? "" : "Additional context: \(additionalContext)")
        
        Please provide:
        1. What type of document might this be based on the collection?
        2. Key features to look for when annotating
        3. Suggested form fields that should be filled
        """
        
        return try await sendMessage(prompt)
    }
    
    /// Get help with Latin transcription
    func helpWithTranscription(_ text: String) async throws -> String {
        let prompt = """
        Help me transcribe and understand this Latin text from a medieval manuscript:
        "\(text)"
        
        Please provide:
        1. Corrected transcription if needed
        2. Translation to English/Italian
        3. Any notable abbreviations or scribal conventions
        """
        
        return try await sendMessage(prompt)
    }
    
    /// Suggest dating based on script description
    func suggestDating(scriptDescription: String) async throws -> String {
        let prompt = """
        Based on this script description, suggest a possible dating range:
        "\(scriptDescription)"
        
        Consider paleographic features, script evolution, and regional variations.
        """
        
        return try await sendMessage(prompt)
    }
}
