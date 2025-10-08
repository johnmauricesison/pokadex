//
//  UserProfileService.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/23/25.
//


import Foundation
import FirebaseAuth
import FirebaseFirestore

enum UserProfileService {
    private static var db: Firestore { Firestore.firestore() }
    private static var col: CollectionReference { db.collection("users") }

    static func currentUID() throws -> String {
        if let uid = Auth.auth().currentUser?.uid { return uid }
        throw NSError(domain: "UserProfileService", code: 401,
                      userInfo: [NSLocalizedDescriptionKey: "Not signed in"])
    }

    static func fetch() async throws -> UserProfile {
        let uid = try currentUID()
        let ref = col.document(uid)
        let snap = try await ref.getDocument()

        if let data = snap.data() {

            let fullName = data["fullName"] as? String ?? ""
            let username = data["username"] as? String ?? ""
            let bio      = data["bio"] as? String ?? ""
            let location = data["location"] as? String ?? ""
            let website  = data["website"] as? String ?? ""
            let phone    = data["phone"] as? String ?? ""
            let ts       = data["updatedAt"] as? Timestamp
            let updated  = ts?.dateValue() ?? Date()

            return UserProfile(
                id: uid, fullName: fullName, username: username,
                bio: bio, location: location, website: website,
                phone: phone, updatedAt: updated
            )
        } else {

            let fresh = UserProfile(id: uid)
            try await save(fresh)
            return fresh
        }
    }

    static func save(_ profile: UserProfile) async throws {
        let uid = try currentUID()
        let ref = col.document(uid)


        let data: [String: Any] = [
            "fullName": profile.fullName,
            "username": profile.username,
            "bio": profile.bio,
            "location": profile.location,
            "website": profile.website,
            "phone": profile.phone,
            "updatedAt": FieldValue.serverTimestamp()
        ]
        try await ref.setData(data, merge: true)
    }
}

