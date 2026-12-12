//
//  BookmarksScreen.swift
//  Geranium
//
//  Created by Codex on 22.05.2024.
//

import SwiftUI

struct BookmarksScreen: View {
    @ObservedObject var viewModel: BookmarksViewModel
    @EnvironmentObject private var bookmarkStore: BookmarkStore

    private struct BookmarkGroup: Identifiable {
        let region: String
        let items: [Bookmark]
        var id: String { region }
    }

    private var groupedBookmarks: [BookmarkGroup] {
        let groups = Dictionary(grouping: bookmarkStore.bookmarks) { $0.region }
        return groups.keys.sorted { a, b in
            if a.isEmpty { return false }
            if b.isEmpty { return true }
            return a.localizedStandardCompare(b) == .orderedAscending
        }.map { BookmarkGroup(region: $0, items: groups[$0] ?? []) }
    }

    var body: some View {
        Group {
            if #available(iOS 16.0, *) {
                NavigationStack {
                    bookmarksList
                }
            } else {
                NavigationView {
                    bookmarksList
                }
            }
        }
        .sheet(item: $viewModel.editorMode) { mode in
            BookmarkEditorView(mode: mode, onSave: { name, coordinate, note, region in
                viewModel.saveBookmark(name: name, coordinate: coordinate, note: note, region: region)
            }, onCancel: {
                viewModel.dismissEditor()
            })
        }
        .confirmationDialog(
            "检测到旧版 LocSim 收藏，是否导入？",
            isPresented: $viewModel.showImportPrompt,
            titleVisibility: .visible
        ) {
            Button("导入", action: viewModel.performLegacyImport)
            Button("取消", role: .cancel) {}
        }
        .alert(isPresented: $viewModel.showImportResult) {
            Alert(title: Text("导入结果"),
                  message: Text(viewModel.importResultMessage ?? ""),
                  dismissButton: .default(Text("确定")))
        }
        .onAppear {
            viewModel.evaluateLegacyState()
        }
    }

    private var bookmarksList: some View {
        List {
            if bookmarkStore.bookmarks.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "bookmark.slash")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text("暂无收藏")
                        .font(.headline)
                    Text("在地图上放置定位点或使用右上角的 + 号即可保存常用位置。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            } else {
                ForEach(groupedBookmarks) { group in
                    Section(header: Text(group.region.isEmpty ? "未分类" : group.region)) {
                        ForEach(group.items) { bookmark in
                            BookmarkCardView(bookmark: bookmark,
                                             isActive: bookmark.id == bookmarkStore.lastUsedBookmarkID,
                                             action: {
                                viewModel.select(bookmark)
                            })
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    viewModel.delete(bookmark)
                                } label: {
                                    Label("删除", systemImage: "trash")
                                }

                                Button {
                                    viewModel.edit(bookmark)
                                } label: {
                                    Label("编辑", systemImage: "pencil")
                                }
                                .tint(.orange)
                            }
                        }
                        .onMove { source, destination in
                            viewModel.moveBookmarks(in: group.region, from: source, to: destination)
                        }
                        .onDelete { offsets in
                            let ids = Set(group.items.enumerated().compactMap { offsets.contains($0.offset) ? $0.element.id : nil })
                            viewModel.deleteBookmarks(withIDs: ids)
                        }
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("收藏")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                EditButton()
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: viewModel.addBookmark) {
                    Image(systemName: "plus.circle.fill")
                }
                .accessibilityLabel(Text("新增收藏"))
            }
        }
    }
}
