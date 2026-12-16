//
//  SettingsScreen.swift
//  Geranium
//
//  Created by Codex on 22.05.2024.
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers

struct SettingsScreen: View {
    @ObservedObject var viewModel: SettingsViewModel
    @EnvironmentObject private var bookmarkStore: BookmarkStore

    @State private var showDocumentPicker = false
    @State private var exportFile: ExportFile?
    @State private var importMessage: String?

    var body: some View {
        Group {
            if #available(iOS 16.0, *) {
                NavigationStack {
                    settingsList
                        .navigationTitle("设置")
                }
            } else {
                NavigationView {
                    settingsList
                        .navigationTitle("设置")
                }
            }
        }
        .sheet(isPresented: $showDocumentPicker) {
            BookmarkFilePicker { url in
                importBookmarks(from: url)
            }
        }
        .sheet(item: $exportFile) { item in
            BookmarkShareSheet(fileURL: item.url)
        }
        .alert("导入结果", isPresented: Binding(
            get: { importMessage != nil },
            set: { if !$0 { importMessage = nil } }
        )) {
            Button("确定", role: .cancel) {}
        } message: {
            Text(importMessage ?? "")
        }
    }

    private var settingsList: some View {
        List {
            Section(header: Text("模拟行为")) {
                Toggle("点击收藏自动开始模拟", isOn: binding(\.autoStartFromBookmarks))

                VStack(alignment: .leading) {
                    Text("默认地图缩放（米）")
                        .font(.subheadline)
                    Slider(value: binding(\.defaultZoomLevel), in: 10...2000, step: 10)
                    Text(String(format: "%.0f 米", viewModel.settings.defaultZoomLevel))
                        .foregroundStyle(.secondary)
                        .font(.caption)
                }
                .padding(.vertical, 6)
            }

            Section(header: Text("收藏备份"), footer: Text("导出为 JSON 文件，导入时按原顺序完整恢复（含地区分组）。")) {
                Button {
                    exportBookmarks()
                } label: {
                    Label("导出收藏", systemImage: "square.and.arrow.up")
                }

                Button {
                    showDocumentPicker = true
                } label: {
                    Label("导入收藏", systemImage: "square.and.arrow.down")
                }
            }

            Section(header: Text("关于")) {
                HStack {
                    Text("版本")
                    Spacer()
                    Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "-")
                        .foregroundStyle(.secondary)
                }

                Link(destination: URL(string: "https://github.com/Wtrwx/Geranium")!) {
                    Label("GitHub 项目主页", systemImage: "link")
                }
            }
        }
        .listStyle(.insetGrouped)
    }

    private func binding<Value>(_ keyPath: ReferenceWritableKeyPath<LocSimSettings, Value>) -> Binding<Value> {
        Binding(
            get: { viewModel.settings[keyPath: keyPath] },
            set: { viewModel.settings[keyPath: keyPath] = $0 }
        )
    }

    private func exportBookmarks() {
        do {
            let data = try bookmarkStore.exportBookmarksJSON()
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyMMdd"
            let filename = "定位记录_\(formatter.string(from: Date())).json"
            let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let exportDir = documents.appendingPathComponent("GeraniumExport", isDirectory: true)
            try FileManager.default.createDirectory(at: exportDir, withIntermediateDirectories: true, attributes: nil)
            for existing in try FileManager.default.contentsOfDirectory(at: exportDir, includingPropertiesForKeys: nil) {
                try? FileManager.default.removeItem(at: existing)
            }
            let url = exportDir.appendingPathComponent(filename)
            try data.write(to: url)
            exportFile = ExportFile(url: url)
        } catch {
            importMessage = "导出失败：\(error.localizedDescription)"
        }
    }

    private func importBookmarks(from url: URL) {
        defer { url.stopAccessingSecurityScopedResource() }
        guard url.startAccessingSecurityScopedResource() else {
            importMessage = "无法读取所选文件。"
            return
        }
        do {
            let data = try Data(contentsOf: url)
            let count = try bookmarkStore.importBookmarksJSON(data)
            importMessage = "成功导入 \(count) 条收藏，顺序已保留。"
        } catch {
            importMessage = "导入失败：\(error.localizedDescription)"
        }
    }
}

private struct BookmarkFilePicker: UIViewControllerRepresentable {
    var onPick: (URL) -> Void

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [UTType.json], asCopy: true)
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(onPick: onPick)
    }

    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        let onPick: (URL) -> Void

        init(onPick: @escaping (URL) -> Void) {
            self.onPick = onPick
        }

        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            if let url = urls.first {
                onPick(url)
            }
        }
    }
}

private struct ExportFile: Identifiable {
    let id = UUID()
    let url: URL
}

private struct BookmarkShareSheet: UIViewControllerRepresentable {
    let fileURL: URL

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: [fileURL], applicationActivities: nil)
        controller.completionWithItemsHandler = { _, _, _, _ in
            try? FileManager.default.removeItem(at: fileURL)
        }
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
