//
//  PropertyValueInput.swift
//  amplitude-test-app
//

import SwiftUI

struct PropertyValueInput: View {
    let dataType: DataType
    @Binding var stringValue: String
    @Binding var arrayValue: [String]
    @Binding var boolValue: String
    var placeholder: String = "Property value"

    var body: some View {
        switch dataType {
        case .string:
            styledTextField(placeholder: placeholder, text: $stringValue)
        case .number:
            styledTextField(placeholder: placeholder, text: $stringValue)
                .keyboardType(.decimalPad)
        case .boolean:
            BooleanPicker(selection: $boolValue)
        case .array:
            ArrayInputView(items: $arrayValue)
        }
    }

    @ViewBuilder
    private func styledTextField(placeholder: String, text: Binding<String>) -> some View {
        TextField(placeholder, text: text)
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview("String") {
    PropertyValueInput(
        dataType: .string,
        stringValue: .constant("hello"),
        arrayValue: .constant([]),
        boolValue: .constant("")
    )
    .padding()
}

#Preview("Number") {
    PropertyValueInput(
        dataType: .number,
        stringValue: .constant("42"),
        arrayValue: .constant([]),
        boolValue: .constant("")
    )
    .padding()
}

#Preview("Boolean") {
    @Previewable @State var boolValue = ""
    PropertyValueInput(
        dataType: .boolean,
        stringValue: .constant(""),
        arrayValue: .constant([]),
        boolValue: $boolValue
    )
    .padding()
}

#Preview("Array") {
    @Previewable @State var arrayValue = ["item1", "item2"]
    PropertyValueInput(
        dataType: .array,
        stringValue: .constant(""),
        arrayValue: $arrayValue,
        boolValue: .constant("")
    )
    .padding()
}
