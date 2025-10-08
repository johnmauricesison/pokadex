//
//  AuthService.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/23/25.
//


import Foundation
import FirebaseAuth

enum AuthError: LocalizedError {
    case noUser
    var errorDescription: String? {
        switch self {
        case .noUser: return "No authenticated user."
        }
    }
}

enum AuthService {
    static var currentUID: String? { Auth.auth().currentUser?.uid }

    // MARK: - Email/Password

    static func signUp(email: String, password: String) async throws -> User {
        try await withCheckedThrowingContinuation { (cont: CheckedContinuation<User, Error>) in
            Auth.auth().createUser(withEmail: email, password: password) { result, error in
                if let error { cont.resume(throwing: error); return }
                guard let user = result?.user else {
                    cont.resume(throwing: AuthError.noUser); return
                }
                cont.resume(returning: user)
            }
        }
    }

    static func signIn(email: String, password: String) async throws -> User {
        try await withCheckedThrowingContinuation { (cont: CheckedContinuation<User, Error>) in
            Auth.auth().signIn(withEmail: email, password: password) { result, error in
                if let error { cont.resume(throwing: error); return }
                guard let user = result?.user else {
                    cont.resume(throwing: AuthError.noUser); return
                }
                cont.resume(returning: user)
            }
        }
    }

    static func sendPasswordReset(email: String) async throws {
        try await withCheckedThrowingContinuation { (cont: CheckedContinuation<Void, Error>) in
            Auth.auth().sendPasswordReset(withEmail: email) { error in
                if let error { cont.resume(throwing: error) }
                else { cont.resume(returning: ()) }
            }
        }
    }

    static func signOut() throws {
        try Auth.auth().signOut()
    }

    // MARK: - Auth State

    @discardableResult
    static func addStateListener(_ onChange: @escaping (User?) -> Void) -> AuthStateDidChangeListenerHandle {
        Auth.auth().addStateDidChangeListener { _, user in onChange(user) }
    }

    static func removeStateListener(_ handle: AuthStateDidChangeListenerHandle?) {
        if let handle { Auth.auth().removeStateDidChangeListener(handle) }
    }
}
