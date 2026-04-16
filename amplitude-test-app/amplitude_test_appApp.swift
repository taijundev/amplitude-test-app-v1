//
//  amplitude_test_appApp.swift
//  amplitude-test-app
//

import SwiftUI
import AmplitudeSwift
import Experiment

@main
struct amplitude_test_appApp: App {
    // App struct 초기화 시점에 즉시 SDK 초기화 (가장 이른 실행 시점)
    let amplitude = Amplitude(configuration: Configuration(
        apiKey: "c9d6c776f682045c5a2456782659cb49",
        logLevel: LogLevelEnum.DEBUG,
        autocapture: .sessions
    ))

    let experiment = Experiment.initializeWithAmplitudeAnalytics(
        apiKey: "client-ZAXnrvfOzA866W08BjyYYp49RK8klVNm",
        config: ExperimentConfigBuilder().build()
    )

    init() {
        // escaping closure 안에서 struct의 self 캡처 불가 → 로컬 상수로 꺼내서 캡처
        let exp = experiment
        exp.fetch(user: nil) { _, error in
            if let error {
                print("[TJTest-Exp-fetch] fetch 실패: \(error)")
                return
            }
            let variants = exp.all()
            print("[TJTest-Exp-fetch] fetch 성공 - variants: \(variants)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView(amplitude: amplitude, experiment: experiment)
        }
    }
}
