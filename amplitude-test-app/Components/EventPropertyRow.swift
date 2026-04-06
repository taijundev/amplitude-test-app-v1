//
//  EventPropertyRow.swift
//  amplitude-test-app
//

import SwiftUI

struct EventPropertyRow: View {
    @Binding var property: EventProperty
    let onDelete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Property")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.secondary)
                Spacer()
                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .font(.system(size: 14))
                        .foregroundColor(.red.opacity(0.8))
                        .frame(width: 28, height: 28)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }

            fieldGroup(label: "Property Name") {
                TextField("Property name", text: $property.name)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
            }

            fieldGroup(label: "Data Type") {
                DataTypePicker(selection: $property.dataType)
                    .onChange(of: property.dataType) {
                        property.stringValue = ""
                        property.arrayValue = []
                        property.boolValue = ""
                    }
            }

            fieldGroup(label: "Property Value") {
                PropertyValueInput(
                    dataType: property.dataType,
                    stringValue: $property.stringValue,
                    arrayValue: $property.arrayValue,
                    boolValue: $property.boolValue,
                    placeholder: "Value"
                )
            }
        }
        .padding(12)
        .background(Color(.systemGray6).opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }

    @ViewBuilder
    private func fieldGroup<V: View>(label: String, @ViewBuilder content: () -> V) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.secondary)
            content()
        }
    }
}

#Preview {
    @Previewable @State var property = EventProperty(
        name: "button_color",
        dataType: .string,
        stringValue: "blue"
    )
    EventPropertyRow(property: $property, onDelete: {})
        .padding()
}
