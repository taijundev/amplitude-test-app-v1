//
//  ArrayInputView.swift
//  amplitude-test-app
//

import SwiftUI

// MARK: - Flow Layout

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        computeLayout(subviews: subviews, maxWidth: proposal.width ?? .infinity).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = computeLayout(subviews: subviews, maxWidth: bounds.width)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                anchor: .topLeading,
                proposal: .unspecified
            )
        }
    }

    private struct LayoutResult {
        let positions: [CGPoint]
        let size: CGSize
    }

    private func computeLayout(subviews: Subviews, maxWidth: CGFloat) -> LayoutResult {
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var maxRowWidth: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth && !positions.isEmpty {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            maxRowWidth = max(maxRowWidth, x)
        }

        let totalHeight = positions.isEmpty ? 0 : y + rowHeight
        return LayoutResult(
            positions: positions,
            size: CGSize(width: min(maxRowWidth, maxWidth), height: totalHeight)
        )
    }
}

// MARK: - Tag Chip

struct TagChip: View {
    let text: String
    let onRemove: () -> Void

    private let chipBlue = Color(red: 0.118, green: 0.251, blue: 0.686)
    private let chipBlueBg = Color(red: 0.859, green: 0.918, blue: 0.996)

    var body: some View {
        HStack(spacing: 4) {
            Text(text)
                .font(.caption)
                .foregroundColor(chipBlue)
            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(chipBlue)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(chipBlueBg)
        .clipShape(Capsule())
    }
}

// MARK: - Array Input View

struct ArrayInputView: View {
    @Binding var items: [String]
    var placeholder: String = "Add array item"

    // UUID 기반 안정적 ID를 사용하는 내부 구조체
    private struct TaggedItem: Identifiable {
        let id = UUID()
        var value: String
    }

    @State private var taggedItems: [TaggedItem] = []
    @State private var inputText: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                TextField(placeholder, text: $inputText)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .onSubmit { addItem() }

                Button(action: addItem) {
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 36, height: 36)
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }

            if !taggedItems.isEmpty {
                FlowLayout(spacing: 8) {
                    // id: \.id (UUID) 사용으로 삭제 시 인덱스 불일치 크래시 방지
                    ForEach(taggedItems) { tagged in
                        TagChip(text: tagged.value) {
                            removeItem(id: tagged.id)
                        }
                    }
                }
                .padding(8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
            }
        }
        .onAppear {
            taggedItems = items.map { TaggedItem(value: $0) }
        }
        .onChange(of: items) {
            // 외부에서 items가 변경될 때(예: dataType 변경으로 초기화) 동기화
            let currentValues = taggedItems.map(\.value)
            if items != currentValues {
                taggedItems = items.map { TaggedItem(value: $0) }
            }
        }
    }

    private func addItem() {
        let trimmed = inputText.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        taggedItems.append(TaggedItem(value: trimmed))
        items = taggedItems.map(\.value)
        inputText = ""
    }

    private func removeItem(id: UUID) {
        taggedItems.removeAll { $0.id == id }
        items = taggedItems.map(\.value)
    }
}
