//
//  BookMarkSlider.swift
//  Geranium
//
//  Created by cclerc on 21.12.23.
//

import SwiftUI
import AlertKit

struct Bookmark: Identifiable {
    var id = UUID()
    var name: String
    var lat: Double
    var long: Double
    var region: String = ""
}

private struct BookmarkGroup: Identifiable {
    let region: String
    let items: [Bookmark]
    var id: String { region }
}

struct BookMarkSlider: View {
    @Environment(\.dismiss) var dismiss
    @Binding var lat: Double
    @Binding var long: Double
    @State private var name = ""
    @State private var result: Bool = false
    @AppStorage("isMika") var isMika: Bool = false
    @State private var bookmarks: [Bookmark] = BookMarkRetrieve().map {
        Bookmark(name: $0["name"] as? String ?? "", lat: $0["lat"] as? Double ?? 0, long: $0["long"] as? Double ?? 0, region: $0["region"] as? String ?? "")
    }

    private var groupedBookmarks: [BookmarkGroup] {
        let groups = Dictionary(grouping: bookmarks) { $0.region }
        return groups.keys.sorted { a, b in
            if a.isEmpty { return false }
            if b.isEmpty { return true }
            return a.localizedStandardCompare(b) == .orderedAscending
        }.map { BookmarkGroup(region: $0, items: groups[$0] ?? []) }
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(groupedBookmarks) { group in
                    Section(header: Text(group.region.isEmpty ? "Unsorted" : group.region)) {
                        ForEach(group.items) { bookmark in
                            Button(action: {
                                close()
                                LocSimManager.startLocSim(location: .init(latitude: bookmark.lat, longitude: bookmark.long))
                                AlertKitAPI.present(
                                    title: "Started !",
                                    icon: .done,
                                    style: .iOS17AppleMusic,
                                    haptic: .success
                                )
                            }) {
                                VStack(alignment: .leading) {
                                    Text("\(bookmark.name)")
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                    Text("Latitude: \(bookmark.lat) Longitude: \(bookmark.long)")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                            .contentShape(Rectangle())
                            .swipeActions(edge: .trailing) {
                                Button {
                                    changeRegion(for: bookmark)
                                } label: {
                                    Label("Region", systemImage: "folder")
                                }
                                .tint(.blue)
                            }
                        }
                        .onDelete { offsets in
                            deleteBookmark(in: group.region, at: offsets)
                        }
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Text("Bookmarks")
                        .font(.title2)
                        .bold()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        if lat != 0.00 && long != 0.00 {
                            UIApplication.shared.TextFieldAlert(
                                title: "Enter bookmark name",
                                textFieldPlaceHolder: "Example...",
                                secondTextFieldPlaceHolder: "Region / Folder (optional)"
                            ) { enteredText, enteredRegion in
                                let bookmarkName = enteredText ?? "Unknown"
                                result = BookMarkSave(lat: lat, long: long, name: bookmarkName, region: enteredRegion ?? "")
                                reloadBookmarks()
                            }

                        } else {
                            UIApplication.shared.confirmAlert(title: "Your position is set to 0", body: "Are you sure you want to continue? This might be a mistake; try picking somewhere on the map", onOK: {
                                UIApplication.shared.TextFieldAlert(title: "Enter bookmark name", textFieldPlaceHolder: "Example...", secondTextFieldPlaceHolder: "Region / Folder (optional)", completion: { enteredText, enteredRegion in
                                    result = BookMarkSave(lat: lat, long: long, name: enteredText ?? "Unknown", region: enteredRegion ?? "")
                                    reloadBookmarks()
                                    AlertKitAPI.present(
                                        title: "Added !",
                                        icon: .done,
                                        style: .iOS17AppleMusic,
                                        haptic: .success
                                    )
                                })
                            }, noCancel: false)
                        }
                    }) {
                        Image(systemName: "plus")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 24, height: 24)
                    }
                }
            }
            .overlay(
                    Group {
                        if bookmarks.isEmpty {
                            VStack {
                                Text("No bookmarks saved.")
                                    .foregroundColor(.secondary)
                                    .font(.title)
                                    .padding()
                                    .multilineTextAlignment(.center)
                                Text("To add a bookmark, select a custom location then tap the + button.")
                                    .foregroundColor(.secondary)
                                    .font(.footnote)
                                    .multilineTextAlignment(.center)
                            }
                        }
                    }
                    , alignment: .center
                )
            .onAppear {
                if isThereAnyMika(), !isMika {
                    UIApplication.shared.confirmAlert(title:"Mika's LocSim bookmarks/records detected.", body: "Do you want to import them ?", onOK: {
                        importMika()
                        reloadBookmarks()
                        isMika.toggle()
                    }, noCancel: false, yes: true)
                }
            }
        }
    }

    private func reloadBookmarks() {
        bookmarks = BookMarkRetrieve().map {
            Bookmark(name: $0["name"] as? String ?? "", lat: $0["lat"] as? Double ?? 0, long: $0["long"] as? Double ?? 0, region: $0["region"] as? String ?? "")
        }
    }

    private func deleteBookmark(in region: String, at offsets: IndexSet) {
        let ids = (groupedBookmarks.first { $0.region == region }?.items ?? [])
            .enumerated()
            .compactMap { offsets.contains($0.offset) ? $0.element.id : nil }
        bookmarks.removeAll { ids.contains($0.id) }
        updateBookmarks()
        AlertKitAPI.present(
            title: "Deleted !",
            icon: .done,
            style: .iOS17AppleMusic,
            haptic: .success
        )
    }

    private func changeRegion(for bookmark: Bookmark) {
        UIApplication.shared.TextFieldAlert(
            title: "Move to region",
            message: "Leave empty to move back to Unsorted",
            textFieldPlaceHolder: bookmark.region.isEmpty ? "Region / Folder" : bookmark.region
        ) { text, _ in
            guard let index = bookmarks.firstIndex(where: { $0.id == bookmark.id }) else { return }
            bookmarks[index].region = text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            updateBookmarks()
        }
    }

    let sharedUserDefaultsSuiteName = "group.live.cclerc.geraniumBookmarks"
    private func updateBookmarks() {
        let sharedUserDefaults = UserDefaults(suiteName: sharedUserDefaultsSuiteName)
        sharedUserDefaults?.set(bookmarks.map { ["name": $0.name, "lat": $0.lat, "long": $0.long, "region": $0.region] }, forKey: "bookmarks")
        sharedUserDefaults?.synchronize()
    }
    
    func close() {
        dismiss()
    }
}
