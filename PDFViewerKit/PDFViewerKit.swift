//
//  PDFViewerKit.swift
//  PDFViewerKit
//
//  Created by Noman belim on 29/12/25.
//

import Foundation
import SwiftUI
import PDFKit
import UniformTypeIdentifiers

// MARK: - PUBLIC PDF VIEWER
public struct PDFViewer: View {

    @Binding var document: PDFDocument?
    @State private var showPicker = false

    public init(document: Binding<PDFDocument?>) {
        self._document = document
    }

    public var body: some View {
        Group {
            if let document {
                PDFViewerContainer(document: document)
            } else {
                emptyState
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showPicker = true
                } label: {
                    Image(systemName: "folder")
                }
            }
        }
        .sheet(isPresented: $showPicker) {
            PDFDocumentPicker(document: $document)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "doc.richtext")
                .font(.system(size: 60))
                .foregroundColor(.gray)

            Text("No PDF Selected")
                .font(.title3)
                .foregroundColor(.secondary)

            Button("Select PDF") {
                showPicker = true
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

// MARK: - INTERNAL PDF VIEW CONTAINER
private struct PDFViewerContainer: View {

    let document: PDFDocument

    @State private var currentPage = 1
    @State private var totalPages = 1
    @State private var zoomScale: CGFloat = 1.0

    var body: some View {
        VStack(spacing: 0) {

            toolbar

            PDFKitView(
                document: document,
                currentPage: $currentPage,
                totalPages: $totalPages,
                zoomScale: $zoomScale
            )
        }
    }

    private var toolbar: some View {
        HStack {
            Button { previousPage() } label: {
                Image(systemName: "chevron.left")
            }
            .disabled(currentPage <= 1)

            Text("Page \(currentPage) / \(totalPages)")
                .font(.caption)
                .frame(minWidth: 110)

            Button { nextPage() } label: {
                Image(systemName: "chevron.right")
            }
            .disabled(currentPage >= totalPages)

            Spacer()

            Button { zoomOut() } label: {
                Image(systemName: "minus.magnifyingglass")
            }
            .disabled(zoomScale <= 0.5)

            Text("\(Int(zoomScale * 100))%")
                .font(.caption)

            Button { zoomIn() } label: {
                Image(systemName: "plus.magnifyingglass")
            }
            .disabled(zoomScale >= 3.0)

            Button { resetZoom() } label: {
                Image(systemName: "arrow.clockwise")
            }
        }
        .padding(8)
        .background(.ultraThinMaterial)
    }

    private func nextPage() { currentPage += 1 }
    private func previousPage() { currentPage -= 1 }
    private func zoomIn() { zoomScale = min(zoomScale + 0.25, 3.0) }
    private func zoomOut() { zoomScale = max(zoomScale - 0.25, 0.5) }
    private func resetZoom() { zoomScale = 1.0 }
}

// MARK: - PDFKIT WRAPPER
private struct PDFKitView: UIViewRepresentable {

    let document: PDFDocument
    @Binding var currentPage: Int
    @Binding var totalPages: Int
    @Binding var zoomScale: CGFloat

    func makeUIView(context: Context) -> PDFView {
        let pdfView = PDFView()
        pdfView.autoScales = true
        pdfView.document = document

        totalPages = document.pageCount

        NotificationCenter.default.addObserver(
            context.coordinator,
            selector: #selector(Coordinator.pageChanged),
            name: .PDFViewPageChanged,
            object: pdfView
        )

        return pdfView
    }

    func updateUIView(_ pdfView: PDFView, context: Context) {
        if let page = document.page(at: currentPage - 1) {
            pdfView.go(to: page)
        }
        pdfView.scaleFactor = zoomScale
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject {
        let parent: PDFKitView

        init(_ parent: PDFKitView) {
            self.parent = parent
        }

        @objc func pageChanged(_ notification: Notification) {
            guard let pdfView = notification.object as? PDFView,
                  let page = pdfView.currentPage,
                  let document = pdfView.document else { return }

            let index = document.index(for: page)
            parent.currentPage = index + 1
        }
    }
}

// MARK: - DOCUMENT PICKER
private struct PDFDocumentPicker: UIViewControllerRepresentable {

    @Binding var document: PDFDocument?
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(
            forOpeningContentTypes: [.pdf],
            asCopy: true
        )
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        let parent: PDFDocumentPicker

        init(_ parent: PDFDocumentPicker) {
            self.parent = parent
        }

        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first,
                  let pdf = PDFDocument(url: url) else { return }

            parent.document = pdf
            parent.dismiss()
        }
    }
}
