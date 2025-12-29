# 📄 PDF Viewer (SwiftUI Helper)

A lightweight **SwiftUI PDF Viewer helper** built on top of **PDFKit**, designed to let developers **open, view, and navigate PDF files** with **minimal code**.

> ✅ **PDFKit is an Apple-provided, built-in framework**
> ❌ No third-party libraries required
> ❌ No external dependencies
 
---

## ✨ Features

* 📂 Pick PDF files using system document picker
* 📄 Render PDFs using **PDFKit (built-in iOS framework)**
* ⬅️➡️ Page navigation (Next / Previous)
* 🔍 Zoom in, zoom out, reset zoom
* 🔐 App Store safe (system picker)

---

## 📦 Files Included

| File                 | Purpose                    |
| -------------------- | -------------------------- |
| `PDFViewerKit.swift` | Reusable PDF viewer helper |
| `ContentView.swift`  | Example usage              |

---

## 🚀 How It Works (Overview)

* Uses **UIDocumentPickerViewController** to select PDF files
* Displays PDFs using **PDFKit (Apple’s native framework)**
* Manages page count, zoom, and navigation internally
* Exposes only **one binding** to the developer

You **don’t write any PDFKit or picker code** in your view.

---

## 🛠 Setup

### 1️⃣ Import PDFKit (Built-in)

```swift
import PDFKit
```

> ℹ️ PDFKit ships with iOS — no installation or package manager required.

---

### 2️⃣ Add the Helper File

Copy the following file into your project:

* `PDFViewerKit.swift`

No additional setup required.

---

## 🧑‍💻 Usage in SwiftUI

### Step 1: Create a PDF State Variable

```swift
@State private var pdfDocument: PDFDocument?
```

---

### Step 2: Use the PDF Viewer

```swift
PDFViewer(document: $pdfDocument)
```

That’s it 🎉

---

## ✅ Full Example

```swift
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
```

---

## 📂 What the Viewer Handles Automatically

* PDF file selection
* Loading PDF into memory
* Page count tracking
* Page navigation
* Zoom controls
* Empty state UI

---

## ❓ FAQ

### Is PDFKit built into SwiftUI?

✔ **PDFKit is a native Apple framework**, available on iOS.
SwiftUI uses it via a wrapper (`UIViewRepresentable`).

### Do I need permissions?

❌ No additional permissions required for PDF selection.

### Can I access the selected PDF?

✔ Yes, the selected `PDFDocument` is stored in your bound variable.

---
 