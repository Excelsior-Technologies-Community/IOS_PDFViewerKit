//
//  ContentView.swift
//  PDFViewerKit
//
//  Created by Noman belim on 29/12/25.
//

import SwiftUI
import SwiftUI
import PDFKit

struct ContentView: View {

    @State private var pdfDocument: PDFDocument?

    var body: some View {
        NavigationView {
            PDFViewer(document: $pdfDocument)
                .navigationTitle("PDF Viewer")
        }
    }
}


#Preview {
    ContentView()
}
