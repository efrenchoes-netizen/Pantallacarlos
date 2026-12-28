import SwiftUI
@main struct PantallaCarlosApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    var body: some Scene { WindowGroup { ContentView() } }
}
final class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // CarPlay scenes are declared in Info.plist; return default for phone.
        return UISceneConfiguration(name: nil, sessionRole: connectingSceneSession.role)
    }
}
