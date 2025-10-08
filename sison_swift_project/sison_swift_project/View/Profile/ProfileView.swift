// Views/Profile/ProfileView.swift

 import SwiftUI

 import FirebaseAuth
 
struct ProfileView: View {

     @StateObject private var vm = ProfileViewModel()

     @State private var isEditing = false

     @FocusState private var focus: Field?

     enum Field { case fullName, username, bio, location, website, phone }
 
    var body: some View {

         NavigationStack {

             Form {

                 // ACCOUNT HEADER

                 Section {

                     HStack(alignment: .center, spacing: 12) {

                         // Initials bubble (simple avatar)

                         ZStack {

                             Circle().fill(.ultraThinMaterial)

                             Text(initials(from: vm.fullName))

                                 .font(.headline)

                         }

                         .frame(width: 48, height: 48)

                         .overlay(Circle().stroke(.white.opacity(0.35)))
 
                        VStack(alignment: .leading, spacing: 2) {

                             Text("Pokadex Account").font(.headline)

                             Text(vm.email.isEmpty ? "—" : vm.email)

                                 .font(.subheadline)

                                 .foregroundStyle(.secondary)

                         }

                         Spacer()

                     }

                     .padding(.vertical, 4)

                 }
 
                // PROFILE

                 Section("Profile") {

                     TextField("Full Name", text: $vm.fullName)

                         .disabled(!isEditing)

                         .opacity(isEditing ? 1 : 0.7)

                         .focused($focus, equals: .fullName)
 
                    TextField("Username", text: $vm.username)

                         .textInputAutocapitalization(.never)

                         .autocorrectionDisabled()

                         .disabled(!isEditing)

                         .opacity(isEditing ? 1 : 0.7)

                         .focused($focus, equals: .username)
 
                    TextField("Bio", text: $vm.bio, axis: .vertical)

                         .lineLimit(2...4)

                         .disabled(!isEditing)

                         .opacity(isEditing ? 1 : 0.7)

                         .focused($focus, equals: .bio)

                 }
 
                // CONTACT

                 Section("Contact") {

                     TextField("Location", text: $vm.location)

                         .disabled(!isEditing)

                         .opacity(isEditing ? 1 : 0.7)

                         .focused($focus, equals: .location)
 
                    TextField("Website", text: $vm.website)

                         .keyboardType(.URL)

                         .textInputAutocapitalization(.never)

                         .autocorrectionDisabled()

                         .disabled(!isEditing)

                         .opacity(isEditing ? 1 : 0.7)

                         .focused($focus, equals: .website)
 
                    TextField("Phone", text: $vm.phone)

                         .keyboardType(.phonePad)

                         .disabled(!isEditing)

                         .opacity(isEditing ? 1 : 0.7)

                         .focused($focus, equals: .phone)

                 }
 
                // STATUS

                 if let err = vm.errorMessage, !err.isEmpty {

                     Section { Text(err).foregroundStyle(.red) }

                 } else if let ok = vm.savedMessage {

                     Section { Text(ok).foregroundStyle(.green) }

                 }
 
                // SETTINGS (only the essential: Logout)

                 Section("Settings") {

                     Button(role: .destructive) {

                         try? AuthService.signOut()

                     } label: {

                         Label("Log Out", systemImage: "rectangle.portrait.and.arrow.right")

                     }

                 }

             }

             .scrollDismissesKeyboard(.interactively)

             .background(GlassBackground())

             .navigationTitle("Profile & Settings")

             .toolbar {

                 // Edit / Done button in the nav bar

                 ToolbarItem(placement: .navigationBarTrailing) {

                     Button {

                         Task { await toggleEdit() }

                     } label: {

                         if isEditing {

                             Text("Done").bold()

                         } else {

                             Image(systemName: "pencil")

                         }

                     }

                     .disabled(vm.isLoading)

                 }

             }

             .toolbar {

                 // keyboard “Done”

                 ToolbarItemGroup(placement: .keyboard) {

                     Spacer()

                     Button("Done") { focus = nil }

                 }

             }

             .task {

                 await vm.load()

             }

         }

     }
 
    // MARK: - Actions
 
    private func toggleEdit() async {

         if isEditing {

             // Leaving edit mode → save

             focus = nil

             await vm.save()

             if vm.errorMessage == nil { isEditing = false }

         } else {

             // Enter edit mode

             withAnimation(.snappy) { isEditing = true }

             focus = .fullName

         }

     }
 
    private func initials(from name: String) -> String {

         let parts = name.split(separator: " ")

         let first = parts.first?.first.map { String($0) } ?? "P"

         let last  = parts.dropFirst().first?.first.map { String($0) } ?? "K"

         return (first + last).uppercased()

     }

 }
