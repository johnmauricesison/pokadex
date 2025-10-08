//
//  PomodoroController.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//

import Foundation
import Combine

@MainActor
final class PomodoroController: ObservableObject {
    @Published var totalTime: Int
    @Published var timeRemaining: Int
    @Published var isRunning = false

    private var timer: AnyCancellable?

    init(minutes: Int = 30) {
        self.totalTime = minutes * 60
        self.timeRemaining = minutes * 60
    }

    func start() {
        guard !isRunning else { return }
        isRunning = true
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                if self.timeRemaining > 0 { self.timeRemaining -= 1 }
                else { self.stop(reset: false) }
            }
    }

    func stop(reset: Bool = true) {
        isRunning = false
        timer?.cancel(); timer = nil
        if reset { timeRemaining = totalTime }
    }

    func set(minutes: Int) {
        totalTime = minutes * 60
        timeRemaining = minutes * 60
    }

    func formatted(_ seconds: Int) -> String {
        let m = seconds / 60, s = seconds % 60
        return String(format: "%02d:%02d", m, s)
    }
}
