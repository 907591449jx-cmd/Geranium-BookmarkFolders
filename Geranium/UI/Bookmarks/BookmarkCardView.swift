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
            HStack {
                Text(bookmark.name)
                    .font(.body)
                    .lineLimit(1)
                Spacer()
                if isActive {
                    Image(systemName: "dot.radiowaves.right")
                        .font(.caption)
                        .foregroundStyle(.green)
                }
            }
            .padding(.vertical, 6)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
