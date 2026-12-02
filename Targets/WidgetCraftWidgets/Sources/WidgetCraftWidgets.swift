import SwiftUI
import WidgetKit

@main
struct WidgetCraftWidgetBundle: WidgetBundle {
    var body: some Widget {
        ClockWidget()
        QuoteWidget()
        StepperWidget()
        StepsWidget()
        BatteryWidget()
    }
}
