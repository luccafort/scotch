import AppKit
import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var image: NSImage?

    var body: some View {
        Group {
            if let image {
                Image(nsImage: image)
                    .resizable()
                    .scaledToFit()
            } else {
                ContentUnavailableView(
                    "画像をドロップ",
                    systemImage: "photo.on.rectangle",
                    description: Text("ここに画像ファイルをドラッグしてください")
                )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .dropDestination(for: URL.self) { urls, _ in
            guard let url = urls.first, let loaded = NSImage(contentsOf: url) else { return false }
            image = loaded
            return true
        }
    }
}
