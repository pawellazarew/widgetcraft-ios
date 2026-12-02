import ComposableArchitecture
import SwiftUI
import WidgetCraftKit

@main
struct WidgetCraftApp: App {
    var body: some Scene {
        WindowGroup {
            AppView(
                store: Store(initialState: AppFeature.State()) {
                    AppFeature()
                }
            )
        }
    }
}
