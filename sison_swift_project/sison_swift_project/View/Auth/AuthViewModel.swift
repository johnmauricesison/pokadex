//
//  AuthViewModel.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/23/25.
//

import Foundation
import FirebaseAuth

@MainActor
final class AuthViewModel: ObservableObject {
    enum Mode { case signIn, signUp, forgot }
    @Published var mode: Mode = .signIn

    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var infoMessage: String?

    private var listenerHandle: AuthStateDidChangeListenerHandle?

    deinit { AuthService.removeStateListener(listenerHandle) }

    func bindAuthState(onChange: @escaping (User?) -> Void) {
        listenerHandle = AuthService.addStateListener(onChange)
    }

    func submit() async {
        errorMessage = nil
        infoMessage = nil
        let email = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let password = password.trimmingCharacters(in: .whitespacesAndNewlines)

        guard email.contains("@"), email.contains(".") else {
            errorMessage = "Enter a valid email."; return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            switch mode {
            case .signIn:
                _ = try await AuthService.signIn(email: email, password: password)

            case .signUp:
                guard password.count >= 6 else { errorMessage = "Password must be at least 6 characters."; return }
                guard password == confirmPassword else { errorMessage = "Passwords do not match."; return }
                _ = try await AuthService.signUp(email: email, password: password)

            case .forgot:
                try await AuthService.sendPasswordReset(email: email)
                infoMessage = "Password reset email sent."
            }
        } catch {
            let ns = error as NSError
            switch ns.code {
            case AuthErrorCode.invalidCredential.rawValue,
                 AuthErrorCode.wrongPassword.rawValue,
                 AuthErrorCode.invalidEmail.rawValue,
                 AuthErrorCode.userNotFound.rawValue:
                errorMessage = "Wrong email or password."
            case AuthErrorCode.networkError.rawValue:
                errorMessage = "Network error. Check your connection."
            case AuthErrorCode.tooManyRequests.rawValue:
                errorMessage = "Too many attempts. Please try again later."
            default:
                errorMessage = "An unexpected error occurred. Please try again."
            }
            print("Auth error: domain=\(ns.domain) code=\(ns.code) info=\(ns.userInfo)")
        }

    }
}
