//
//  BookmarkCardView.swift
//  Geranium
//
//  Created by Codex on 22.05.2024.
//

import SwiftUI

struct BookmarkCardView: View {
    var bookmark: Bookmark
    var isActive: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: 8) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(bookmark.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .lineLimit(1)

                    if let note = bookmark.note, !note.isEmpty {
                        Text(note)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }

                Spacer(minLength: 4)

                if isActive {
                    Label("正在使用", systemImage: "dot.radiowaves.right")
                        .font(.caption2)
                        .foregroundStyle(.green)
                        .fixedSize()
                }
            }
            .padding(.vertical, 6)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
