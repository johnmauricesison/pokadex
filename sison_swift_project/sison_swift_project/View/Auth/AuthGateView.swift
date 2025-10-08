//
//  AuthGateView.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/23/25.
//


import SwiftUI
import FirebaseAuth

struct AuthGateView: View {
    @StateObject private var vm = AuthViewModel()
    @State private var user: User? = nil
    @State private var ready = false

    var body: some View {
        Group {
            if ready {
                if user != nil {
                    ContentView()
                } else {
                    AuthView()
                }
            } else {
                ZStack {
                    GlassBackground()
                    ProgressView().controlSize(.large)
                }
            }
        }
        .onAppear {
            vm.bindAuthState { u in
                self.user = u
                self.ready = true
            }
        }
    }
}
