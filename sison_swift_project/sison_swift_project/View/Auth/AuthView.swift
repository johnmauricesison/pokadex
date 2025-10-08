//
//  AuthView.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/23/25.
//




import SwiftUI

struct AuthView: View {
    @StateObject private var vm = AuthViewModel()
    @FocusState private var focusField: Field?
    @State private var showPassword = false
    @State private var showConfirmPassword = false
    enum Field { case email, password, confirm }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Logo + Title
                    VStack(spacing: 12) {
                        Image("pokadex") // <- your asset name
                            .resizable()
                            .scaledToFit()
                            .frame(width: 84, height: 84)
                            .shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 6)
                        Text("Pokadex")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                    }
                    .padding(.top, 36)

                    // Card
                    GlassCard {
                        VStack(alignment: .leading, spacing: 16) {
                            if let info = vm.infoMessage {
                                Text(info).font(.footnote).foregroundStyle(.green)
                            }
                            if let err = vm.errorMessage {
                                Text(err).font(.footnote).foregroundStyle(.red)
                            }

                            // Email
                            LabeledField(title: "Email") {
                                TextField("Enter your email", text: $vm.email)
                                    .keyboardType(.emailAddress)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled()
                                    .textContentType(.emailAddress)
                                    .focused($focusField, equals: .email)
                                    .submitLabel(.next)
                                    .onSubmit { focusField = .password }
                            }

                            // Password (hide in Forgot)
                            if vm.mode != .forgot {
                                LabeledField(title: "Password") {
                                    ZStack(alignment: .trailing) {
                                        Group {
                                            if showPassword {
                                                TextField("Enter your Password", text: $vm.password)
                                            } else {
                                                SecureField("Enter your Password", text: $vm.password)
                                            }
                                        }
                                        .textContentType(.password)
                                        .focused($focusField, equals: .password)
                                        .submitLabel(vm.mode == .signUp ? .next : .go)
                                        .onSubmit {
                                            if vm.mode == .signUp { focusField = .confirm }
                                            else { Task { await vm.submit() } }
                                        }

                                        Button {
                                            withAnimation(.easeInOut(duration: 0.15)) { showPassword.toggle() }
                                        } label: {
                                            Image(systemName: showPassword ? "eye.slash" : "eye")
                                                .foregroundStyle(.secondary)
                                                .padding(.trailing, 8)
                                        }
                                    }
                                }

                                if vm.mode == .signIn {
                                    HStack {
                                        Spacer()
                                        Button("Forgot Password?") { vm.mode = .forgot }
                                            .font(.caption)
                                    }
                                }
                            }

                            // Confirm (Sign Up only)
                            if vm.mode == .signUp {
                                LabeledField(title: "Confirm Password") {
                                    ZStack(alignment: .trailing) {
                                        Group {
                                            if showConfirmPassword {
                                                TextField("Re-enter your Password", text: $vm.confirmPassword)
                                            } else {
                                                SecureField("Re-enter your Password", text: $vm.confirmPassword)
                                            }
                                        }
                                        .textContentType(.password)
                                        .focused($focusField, equals: .confirm)
                                        .submitLabel(.go)
                                        .onSubmit { Task { await vm.submit() } }

                                        Button {
                                            withAnimation(.easeInOut(duration: 0.15)) { showConfirmPassword.toggle() }
                                        } label: {
                                            Image(systemName: showConfirmPassword ? "eye.slash" : "eye")
                                                .foregroundStyle(.secondary)
                                                .padding(.trailing, 8)
                                        }
                                    }
                                }
                            }

                            // Main actions (Login / Create Account)
                            HStack(spacing: 12) {
                                Button {
                                    if vm.mode == .signIn {
                                        Task { await vm.submit() }
                                    } else {
                                        withAnimation(.snappy) { vm.mode = .signIn }
                                    }
                                } label: {
                                    Text("Login")
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 12)
                                        .background(vm.mode == .signIn ? Color.black : Color.gray.opacity(0.35))
                                        .foregroundColor(.white)
                                        .clipShape(Capsule())
                                }
                                .disabled(vm.isLoading)

                                Button {
                                    if vm.mode == .signUp {
                                        Task { await vm.submit() }
                                    } else {
                                        withAnimation(.snappy) { vm.mode = .signUp }
                                    }
                                } label: {
                                    Text("Create Account")
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 12)
                                        .background(vm.mode == .signUp ? Color.black : Color.gray.opacity(0.35))
                                        .foregroundColor(.white)
                                        .clipShape(Capsule())
                                }
                                .disabled(vm.isLoading)
                            }

                            // Forgot password mode actions
                            if vm.mode == .forgot {
                                Button {
                                    Task { await vm.submit() }
                                } label: {
                                    Text(vm.isLoading ? "Sending…" : "Send Reset Link")
                                        .font(.subheadline).bold()
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(.black)
                                        .foregroundColor(.white)
                                        .clipShape(Capsule())
                                }
                                Button("Back to Login") {
                                    withAnimation(.snappy) { vm.mode = .signIn }
                                }
                                .font(.footnote)
                            }
                        }
                    }
                    .padding(.horizontal)

                    // Rationale (short)
                    GlassCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Welcome to Pokadex").font(.headline)
                            Text("Create an account to sync your decks, backup images, and study anywhere. You can reset your password anytime.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 28)
            }
            .background(GlassBackground())
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// Small helper for the white rounded fields
private struct LabeledField<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            content
                .padding(.vertical, 12)
                .padding(.horizontal, 14)
                .background(.white, in: RoundedRectangle(cornerRadius: 12))
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(.black.opacity(0.05)))
        }
    }
}

