//
//  EventProperty.swift
//  amplitude-test-app
//

import Foundation

enum DataType: String, CaseIterable {
    case string = "String"
    case number = "Number"
    case boolean = "Boolean"
    case array = "Array"
}

struct EventProperty: Identifiable {
    let id = UUID()
    var name: String = ""
    var dataType: DataType = .string
    var stringValue: String = ""
    var arrayValue: [String] = []
    var boolValue: String = ""

    var displayValue: String {
        switch dataType {
        case .string, .number: return stringValue
        case .boolean: return boolValue.isEmpty ? "(선택 없음)" : boolValue
        case .array: return "[\(arrayValue.joined(separator: ", "))]"
        }
    }
}
