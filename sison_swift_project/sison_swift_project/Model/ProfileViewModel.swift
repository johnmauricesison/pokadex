//
//  ProfileViewModel.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/23/25.
//

// ViewModels/ProfileViewModel.swiftimport Foundation
import FirebaseAuth

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var fullName: String = ""
    @Published var username: String = ""
    @Published var bio: String = ""
    @Published var location: String = ""
    @Published var website: String = ""
    @Published var phone: String = ""

    @Published var email: String = ""   // read-only from Auth
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var savedMessage: String?
    

    private(set) var uid: String?

    func load() async {
        isLoading = true; errorMessage = nil; savedMessage = nil
        defer { isLoading = false }
        do {
            let user = try UserProfileService.currentUID()
            self.uid = user
            self.email = Auth.auth().currentUser?.email ?? ""
            let profile = try await UserProfileService.fetch()
            self.fullName = profile.fullName
            self.username = profile.username
            self.bio = profile.bio
            self.location = profile.location
            self.website = profile.website
            self.phone = profile.phone
        } catch {
            errorMessage = (error as NSError).localizedDescription
        }
    }

    func save() async {
        guard let uid = uid else { errorMessage = "Not signed in."; return }
        isLoading = true; errorMessage = nil; savedMessage = nil
        defer { isLoading = false }
        do {
            let profile = UserProfile(
                id: uid,
                fullName: fullName.trimmingCharacters(in: .whitespacesAndNewlines),
                username: username.trimmingCharacters(in: .whitespacesAndNewlines),
                bio: bio.trimmingCharacters(in: .whitespacesAndNewlines),
                location: location.trimmingCharacters(in: .whitespacesAndNewlines),
                website: website.trimmingCharacters(in: .whitespacesAndNewlines),
                phone: phone.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            try await UserProfileService.save(profile)
            savedMessage = "Saved!"
        } catch {
            errorMessage = (error as NSError).localizedDescription
        }
    }
}
