import SwiftUI

struct ContactSupportView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme
    
    @State private var selectedSubject: FeedbackSubject = .general
    @State private var customSubject: String = ""
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var message: String = ""
    @State private var isSubmitting: Bool = false
    @State private var showSuccessAlert: Bool = false
    @State private var showErrorAlert: Bool = false
    @State private var errorMessage: String = ""
    @State private var showCustomSubject: Bool = false
    
    private let feedbackService = FeedbackService.shared
    
    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        (selectedSubject != .other || !customSubject.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
    }
    
    private var finalSubject: String {
        selectedSubject == .other ? customSubject : selectedSubject.displayName
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: Theme.sectionSpacing) {
                headerSection
                subjectSection
                if showCustomSubject {
                    customSubjectSection
                }
                contactInfoSection
                messageSection
                submitButton
            }
            .padding(.horizontal, Theme.screenPadding)
            .padding(.vertical, Theme.sectionSpacing)
        }
        .background(Color.themeBackground.ignoresSafeArea())
        .navigationTitle("Contact Support")
        .navigationBarTitleDisplayMode(.large)
        .alert("Thank You!", isPresented: $showSuccessAlert) {
            Button("OK") { dismiss() }
        } message: {
            Text("Your feedback has been sent successfully. We'll get back to you soon.")
        }
        .alert("Error", isPresented: $showErrorAlert) {
            Button("OK", role: .cancel) {}
            Button("Try Again") { submitFeedback() }
        } message: {
            Text(errorMessage)
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: 12) {
            Image(systemName: "envelope.fill")
                .font(.system(size: 48))
                .foregroundStyle(Color.themeAccent)
            
            Text("We're Here to Help")
                .font(.title2.bold())
                .foregroundColor(.themeText)
            
            Text("Have a question or feedback? We'd love to hear from you. Fill out the form below and our team will get back to you as soon as possible.")
                .font(.subheadline)
                .foregroundColor(.themeSecondaryText)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, 8)
    }
    
    private var subjectSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What can we help you with?")
                .font(.headline)
                .foregroundColor(.themeText)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(FeedbackSubject.allCases) { subject in
                    SubjectButton(
                        subject: subject,
                        isSelected: selectedSubject == subject,
                        action: {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                selectedSubject = subject
                                showCustomSubject = (subject == .other)
                            }
                        }
                    )
                }
            }
        }
        .padding(Theme.cardPadding)
        .background(Color.themeCard)
        .cornerRadius(Theme.cornerRadius)
    }
    
    private var customSubjectSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Custom Subject")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.themeText)
            
            TextField("Enter your subject", text: $customSubject)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .font(.body)
        }
        .padding(Theme.cardPadding)
        .background(Color.themeCard)
        .cornerRadius(Theme.cornerRadius)
        .transition(.move(edge: .top).combined(with: .opacity))
    }
    
    private var contactInfoSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Contact Information")
                .font(.headline)
                .foregroundColor(.themeText)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Name *")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.themeText)
                
                TextField("Your name", text: $name)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.body)
                    .autocorrectionDisabled()
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Email (Optional)")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.themeText)
                
                TextField("your.email@example.com", text: $email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .font(.body)
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .autocapitalization(.none)
                    .autocorrectionDisabled()
            }
        }
        .padding(Theme.cardPadding)
        .background(Color.themeCard)
        .cornerRadius(Theme.cornerRadius)
    }
    
    private var messageSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Message *")
                .font(.headline)
                .foregroundColor(.themeText)
            
            TextEditor(text: $message)
                .frame(minHeight: 120)
                .padding(8)
                .background(Color(.tertiarySystemBackground))
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(.separator), lineWidth: 0.5)
                )
        }
        .padding(Theme.cardPadding)
        .background(Color.themeCard)
        .cornerRadius(Theme.cornerRadius)
    }
    
    private var submitButton: some View {
        Button(action: submitFeedback) {
            HStack(spacing: 8) {
                if isSubmitting {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .scaleEffect(0.8)
                }
                
                Text(isSubmitting ? "Sending..." : "Send Feedback")
                    .font(.headline)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: Theme.buttonHeight)
            .background(
                isFormValid && !isSubmitting
                ? Color.themeAccent
                : Color.themeAccent.opacity(0.5)
            )
            .cornerRadius(Theme.cornerRadius)
        }
        .disabled(!isFormValid || isSubmitting)
        .padding(.top, 8)
    }
    
    private func submitFeedback() {
        guard isFormValid else { return }
        
        isSubmitting = true
        
        let feedback = FeedbackRequest(
            name: name.trimmingCharacters(in: .whitespacesAndNewlines),
            email: email.trimmingCharacters(in: .whitespacesAndNewlines),
            subject: finalSubject,
            message: message.trimmingCharacters(in: .whitespacesAndNewlines),
            appName: "PCOS Cycle"
        )
        
        Task {
            do {
                try await feedbackService.submitFeedback(feedback)
                await MainActor.run {
                    isSubmitting = false
                    showSuccessAlert = true
                }
            } catch {
                await MainActor.run {
                    isSubmitting = false
                    errorMessage = error.localizedDescription
                    showErrorAlert = true
                }
            }
        }
    }
}

enum FeedbackSubject: String, CaseIterable, Identifiable {
    case general = "General Feedback"
    case bug = "Bug Report"
    case feature = "Feature Request"
    case support = "Technical Support"
    case billing = "Billing Question"
    case other = "Other"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .general: return "General Feedback"
        case .bug: return "Bug Report"
        case .feature: return "Feature Request"
        case .support: return "Technical Support"
        case .billing: return "Billing Question"
        case .other: return "Other"
        }
    }
    
    var icon: String {
        switch self {
        case .general: return "star.fill"
        case .bug: return "ladybug.fill"
        case .feature: return "lightbulb.fill"
        case .support: return "wrench.fill"
        case .billing: return "creditcard.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }
}

struct SubjectButton: View {
    let subject: FeedbackSubject
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: subject.icon)
                    .font(.caption)
                Text(subject.displayName)
                    .font(.subheadline)
                    .fontWeight(isSelected ? .semibold : .regular)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundColor(isSelected ? .white : .themeText)
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(isSelected ? Color.themeAccent : Color(.tertiarySystemBackground))
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.themeAccent : Color(.separator), lineWidth: isSelected ? 0 : 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct FeedbackRequest: Codable {
    let name: String
    let email: String
    let subject: String
    let message: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case email
        case subject
        case message
        case appName = "app_name"
    }
    
    let appName: String
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(email, forKey: .email)
        try container.encode(subject, forKey: .subject)
        try container.encode(message, forKey: .message)
        try container.encode(appName, forKey: .appName)
    }
}

class FeedbackService {
    static let shared = FeedbackService()
    
    private let baseURL = "https://feedback-board.iocompile67692.workers.dev"
    
    private init() {}
    
    func submitFeedback(_ feedback: FeedbackRequest) async throws {
        guard let url = URL(string: "\(baseURL)/api/feedback") else {
            throw FeedbackError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            request.httpBody = try JSONEncoder().encode(feedback)
        } catch {
            throw FeedbackError.encodingError
        }
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw FeedbackError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorResponse = try? JSONDecoder().decode(FeedbackErrorResponse.self, from: data) {
                throw FeedbackError.serverError(errorResponse.error)
            }
            throw FeedbackError.httpError(httpResponse.statusCode)
        }
        
        let result = try JSONDecoder().decode(FeedbackResponse.self, from: data)
        
        guard result.success else {
            throw FeedbackError.unknownError
        }
    }
}

struct FeedbackResponse: Codable {
    let success: Bool
    let id: Int?
}

struct FeedbackErrorResponse: Codable {
    let error: String
}

enum FeedbackError: LocalizedError {
    case invalidURL
    case encodingError
    case invalidResponse
    case httpError(Int)
    case serverError(String)
    case unknownError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL"
        case .encodingError:
            return "Failed to encode request data"
        case .invalidResponse:
            return "Invalid response from server"
        case .httpError(let code):
            return "HTTP Error: \(code)"
        case .serverError(let message):
            return message
        case .unknownError:
            return "An unknown error occurred"
        }
    }
}

#Preview {
    NavigationView {
        ContactSupportView()
    }
}
