//
//  Pickers.swift
//  amplitude-test-app
//

import SwiftUI

// MARK: - Shared Dropdown Label

func dropdownLabel(text: String, isPlaceholder: Bool = false) -> some View {
    HStack {
        Text(text)
            .foregroundColor(isPlaceholder ? .secondary : .primary)
        Spacer()
        Image(systemName: "chevron.up.chevron.down")
            .font(.caption)
            .foregroundColor(.secondary)
    }
    .padding(.horizontal, 12)
    .padding(.vertical, 10)
    .background(Color(.systemGray6))
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.25), lineWidth: 1))
}

// MARK: - Data Type Picker

struct DataTypePicker: View {
    @Binding var selection: DataType

    var body: some View {
        Menu {
            ForEach(DataType.allCases, id: \.self) { type in
                Button(action: { selection = type }) {
                    if selection == type {
                        Label(type.rawValue, systemImage: "checkmark")
                    } else {
                        Text(type.rawValue)
                    }
                }
            }
        } label: {
            dropdownLabel(text: selection.rawValue)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Boolean Picker

struct BooleanPicker: View {
    @Binding var selection: String

    var body: some View {
        Menu {
            Button(action: { selection = "true" }) {
                if selection == "true" { Label("true", systemImage: "checkmark") }
                else { Text("true") }
            }
            Button(action: { selection = "false" }) {
                if selection == "false" { Label("false", systemImage: "checkmark") }
                else { Text("false") }
            }
        } label: {
            dropdownLabel(
                text: selection.isEmpty ? "Select true or false" : selection,
                isPlaceholder: selection.isEmpty
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview("DataTypePicker") {
    @Previewable @State var selection: DataType = .string
    DataTypePicker(selection: $selection)
        .padding()
}

#Preview("BooleanPicker") {
    @Previewable @State var selection = ""
    BooleanPicker(selection: $selection)
        .padding()
}
