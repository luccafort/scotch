import SwiftUI

@main
struct ScotchApp: App {
    @NSApplicationDelegateAdaptor private var appDelegate: AppDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 640, minHeight: 480)
        }
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        // .app にせず `swift run` で起動したときも、通常のアプリとして前面に出す
        NSApp.setActivationPolicy(.regular)
        NSApp.activate()
    }
}
