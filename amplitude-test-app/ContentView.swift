//
//  ContentView.swift
//  amplitude-test-app
//

import SwiftUI
import AmplitudeSwift
import Experiment

struct ContentView: View {
    let amplitude: Amplitude
    let experiment: ExperimentClient

    // User ID
    @State private var userId = ""
    @State private var userIdExpanded = false

    // Other Test
    @State private var otherTestExpanded = false

    // User Property
    @State private var userPropertyName = ""
    @State private var userPropertyType: DataType = .string
    @State private var userPropertyStringValue = ""
    @State private var userPropertyArrayValue: [String] = []
    @State private var userPropertyBoolValue = ""
    @State private var userPropertyExpanded = false

    // Event
    @State private var eventName = ""
    @State private var eventProperties: [EventProperty] = []
    @State private var eventExpanded = false

    // Alert
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false

    private let purpleColor = Color(red: 0.576, green: 0.200, blue: 0.918)
    private let blueColor = Color(red: 0.145, green: 0.388, blue: 0.922)

    var body: some View {
        NavigationStack {
        ZStack(alignment: .bottomTrailing) {
            Color(.systemGray6)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    banner

                    VStack(spacing: 12) {
                        CollapsibleCard(title: "User ID", isExpanded: $userIdExpanded) {
                            userIDSection
                        }

                        CollapsibleCard(title: "User Property", isExpanded: $userPropertyExpanded) {
                            userPropertySection
                        }

                        CollapsibleCard(title: "Event", isExpanded: $eventExpanded) {
                            eventSection
                        }

                        CollapsibleCard(title: "Other Test", isExpanded: $otherTestExpanded) {
                            otherTestSection
                        }
                    }
                    .padding(16)
                    .padding(.bottom, 88)
                }
            }

            // Floating Settings Button
            Button {
                alertTitle = "Settings"
                alertMessage = "Settings"
                showAlert = true
            } label: {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 22))
                    .foregroundColor(.white)
                    .frame(width: 56, height: 56)
                    .background(blueColor)
                    .clipShape(Circle())
                    .shadow(color: Color.black.opacity(0.25), radius: 8, x: 0, y: 4)
            }
            .buttonStyle(.plain)
            .padding(.trailing, 24)
            .padding(.bottom, 40)
        }
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
        } // NavigationStack
    }

    // MARK: - Banner

    private var banner: some View {
        LinearGradient(
            gradient: Gradient(colors: [purpleColor, blueColor]),
            startPoint: .leading,
            endPoint: .trailing
        )
        .overlay(
            VStack(spacing: 6) {
                Text("Amplitude Test UI")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Text("Analytics & Experiment")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.85))
            }
            .padding(.vertical, 28)
        )
        .frame(maxWidth: .infinity, minHeight: 100)
    }

    // MARK: - User ID Section

    private var userIDSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text("User ID").font(.subheadline).fontWeight(.medium)
                TextField("Enter User ID", text: $userId)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            primaryButton(title: "Set", action: handleSetUserId)
        }
    }

    // MARK: - User Property Section

    private var userPropertySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Property Name").font(.subheadline).fontWeight(.medium)
                TextField("Property name", text: $userPropertyName)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Data Type").font(.subheadline).fontWeight(.medium)
                DataTypePicker(selection: $userPropertyType)
                    .onChange(of: userPropertyType) {
                        userPropertyStringValue = ""
                        userPropertyArrayValue = []
                        userPropertyBoolValue = ""
                    }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Property Value").font(.subheadline).fontWeight(.medium)
                PropertyValueInput(
                    dataType: userPropertyType,
                    stringValue: $userPropertyStringValue,
                    arrayValue: $userPropertyArrayValue,
                    boolValue: $userPropertyBoolValue,
                    placeholder: "Property value"
                )
            }

            primaryButton(title: "Set", action: handleSetUserProperty)
        }
    }

    // MARK: - Event Section

    private var eventSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Event Name").font(.subheadline).fontWeight(.medium)
                TextField("Enter event name", text: $eventName)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // Event Properties Header
            HStack {
                Text("Event Properties").font(.subheadline).fontWeight(.medium)
                Spacer()
                Button(action: addEventProperty) {
                    HStack(spacing: 4) {
                        Image(systemName: "plus")
                            .font(.system(size: 12, weight: .semibold))
                        Text("Add Property")
                            .font(.caption)
                            .fontWeight(.medium)
                    }
                    .foregroundColor(blueColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(blueColor.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(blueColor.opacity(0.3), lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)
            }

            // Event Properties List
            if eventProperties.isEmpty {
                Text("No event properties added yet")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 32)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(style: StrokeStyle(lineWidth: 1.5, dash: [6, 4]))
                            .foregroundColor(Color.gray.opacity(0.4))
                    )
            } else {
                VStack(spacing: 10) {
                    ForEach($eventProperties) { $property in
                        EventPropertyRow(
                            property: $property,
                            onDelete: { removeEventProperty(id: property.id) }
                        )
                    }
                }
            }

            primaryButton(title: "Send", action: handleSendEvent)
        }
    }

    // MARK: - Other Test Section

    private var otherTestSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            NavigationLink(destination: WebViewTestView(experiment: experiment, userId: amplitude.getUserId())) {
                Text("WebView Test")
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(blueColor)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Shared Primary Button

    @ViewBuilder
    private func primaryButton(title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.body)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(blueColor)
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
    }

    // MARK: - Actions

    private func handleSetUserId() {
        guard !userId.trimmingCharacters(in: .whitespaces).isEmpty else {
            alertTitle = "입력 오류"
            alertMessage = "User ID를 입력해주세요."
            showAlert = true
            return
        }
        amplitude.setUserId(userId: userId)
        alertTitle = "User ID 설정"
        alertMessage = userId
        showAlert = true
        userId = ""
    }

    private func handleSetUserProperty() {
        let trimmedName = userPropertyName.trimmingCharacters(in: .whitespaces)

        guard !trimmedName.isEmpty else {
            alertTitle = "입력 오류"
            alertMessage = "Property Name을 입력해주세요."
            showAlert = true
            return
        }

        if trimmedName.first?.isNumber == true {
            alertTitle = "입력 오류"
            alertMessage = "Property Name은 숫자로 시작할 수 없습니다."
            showAlert = true
            return
        }

        if trimmedName.first?.isLetter == false && trimmedName.first?.isNumber == false {
            alertTitle = "입력 오류"
            alertMessage = "Property Name은 특수기호로 시작할 수 없습니다."
            showAlert = true
            return
        }

        switch userPropertyType {
        case .string:
            if userPropertyStringValue.trimmingCharacters(in: .whitespaces).isEmpty {
                alertTitle = "입력 오류"
                alertMessage = "Property Value를 입력해주세요."
                showAlert = true
                return
            }
        case .number:
            let trimmedValue = userPropertyStringValue.trimmingCharacters(in: .whitespaces)
            if trimmedValue.isEmpty {
                alertTitle = "입력 오류"
                alertMessage = "Property Value를 입력해주세요."
                showAlert = true
                return
            }
            if Double(trimmedValue) == nil {
                alertTitle = "입력 오류"
                alertMessage = "Property Value가 Number 타입이 아닙니다."
                showAlert = true
                return
            }
        case .boolean:
            if userPropertyBoolValue.isEmpty {
                alertTitle = "입력 오류"
                alertMessage = "Boolean 값을 선택해주세요."
                showAlert = true
                return
            }
        case .array:
            if userPropertyArrayValue.isEmpty {
                alertTitle = "입력 오류"
                alertMessage = "Array에 항목을 추가해주세요."
                showAlert = true
                return
            }
        }

        let identify = Identify()
        switch userPropertyType {
        case .string:
            identify.set(property: trimmedName, value: userPropertyStringValue)
        case .number:
            identify.set(property: trimmedName, value: Double(userPropertyStringValue.trimmingCharacters(in: .whitespaces))!)
        case .boolean:
            identify.set(property: trimmedName, value: userPropertyBoolValue == "true")
        case .array:
            identify.set(property: trimmedName, value: userPropertyArrayValue)
        }
        amplitude.identify(identify: identify)

        alertTitle = "User Property 설정 완료"
        alertMessage = trimmedName
        showAlert = true

        userPropertyName = ""
        userPropertyType = .string
        userPropertyStringValue = ""
        userPropertyArrayValue = []
        userPropertyBoolValue = ""
    }

    private func addEventProperty() {
        withAnimation { eventProperties.append(EventProperty()) }
    }

    private func removeEventProperty(id: UUID) {
        withAnimation { eventProperties.removeAll { $0.id == id } }
    }

    private func handleSendEvent() {
        let trimmedName = eventName.trimmingCharacters(in: .whitespaces)

        guard !trimmedName.isEmpty else {
            alertTitle = "입력 오류"
            alertMessage = "Event Name을 입력해주세요."
            showAlert = true
            return
        }

        let startsWithDigit = trimmedName.first?.isNumber == true
        let hasSpecialCharacter = trimmedName.range(
            of: "[^a-zA-Z0-9가-힣ㄱ-ㅎㅏ-ㅣ _\\-]",
            options: .regularExpression
        ) != nil

        if startsWithDigit {
            alertTitle = "입력 오류"
            alertMessage = "Event Name은 숫자로 시작할 수 없습니다."
            showAlert = true
            return
        }
        if hasSpecialCharacter {
            alertTitle = "입력 오류"
            alertMessage = "Event Name에 특수기호를 포함할 수 없습니다."
            showAlert = true
            return
        }

        for (index, prop) in eventProperties.enumerated() {
            let propNumber = index + 1

            if prop.name.trimmingCharacters(in: .whitespaces).isEmpty {
                alertTitle = "입력 오류"
                alertMessage = "Property \(propNumber)의 Property Name을 입력해주세요."
                showAlert = true
                return
            }

            switch prop.dataType {
            case .string:
                if prop.stringValue.trimmingCharacters(in: .whitespaces).isEmpty {
                    alertTitle = "입력 오류"
                    alertMessage = "Property \(propNumber)의 값을 입력해주세요."
                    showAlert = true
                    return
                }
            case .number:
                let trimmedValue = prop.stringValue.trimmingCharacters(in: .whitespaces)
                if trimmedValue.isEmpty {
                    alertTitle = "입력 오류"
                    alertMessage = "Property \(propNumber)의 값을 입력해주세요."
                    showAlert = true
                    return
                }
                if Double(trimmedValue) == nil {
                    alertTitle = "입력 오류"
                    alertMessage = "Property \(propNumber)의 값이 Number 타입이 아닙니다."
                    showAlert = true
                    return
                }
            case .boolean:
                if prop.boolValue.isEmpty {
                    alertTitle = "입력 오류"
                    alertMessage = "Property \(propNumber)의 Boolean 값을 선택해주세요."
                    showAlert = true
                    return
                }
            case .array:
                if prop.arrayValue.isEmpty {
                    alertTitle = "입력 오류"
                    alertMessage = "Property \(propNumber)의 Array에 항목을 추가해주세요."
                    showAlert = true
                    return
                }
            }
        }

        var properties: [String: Any] = [:]
        for prop in eventProperties {
            switch prop.dataType {
            case .string:
                properties[prop.name] = prop.stringValue
            case .number:
                properties[prop.name] = Double(prop.stringValue) ?? prop.stringValue
            case .boolean:
                properties[prop.name] = (prop.boolValue == "true")
            case .array:
                properties[prop.name] = prop.arrayValue
            }
        }

        amplitude.track(
            eventType: trimmedName,
            eventProperties: properties.isEmpty ? nil : properties
        )

        alertTitle = "Event 전송 완료"
        alertMessage = trimmedName
        showAlert = true

        eventName = ""
        eventProperties = []
    }
}

#Preview {
    ContentView(
        amplitude: Amplitude(
            configuration: Configuration(apiKey: "preview")
        ),
        experiment: Experiment.initializeWithAmplitudeAnalytics(
            apiKey: "client-ZAXnrvfOzA866W08BjyYYp49RK8klVNm",
            config: ExperimentConfigBuilder().build()
        )
    )
}
