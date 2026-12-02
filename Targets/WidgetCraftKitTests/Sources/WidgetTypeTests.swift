import Testing
@testable import WidgetCraftKit

@Suite("WidgetType Tests")
struct WidgetTypeTests {

    // MARK: - All Cases

    @Test("All widget types exist")
    func allWidgetTypes() {
        #expect(WidgetType.allCases.count == 10)
    }

    @Test("Widget types are identifiable")
    func widgetTypesIdentifiable() {
        for type in WidgetType.allCases {
            #expect(type.id == type.rawValue)
        }
    }

    // MARK: - Display Names

    @Test("Display names are localized in Russian")
    func displayNamesRussian() {
        #expect(WidgetType.clock.displayName == "Часы")
        #expect(WidgetType.date.displayName == "Дата")
        #expect(WidgetType.quote.displayName == "Цитата")
        #expect(WidgetType.photo.displayName == "Фото")
        #expect(WidgetType.countdown.displayName == "Countdown")
        #expect(WidgetType.stepper.displayName == "Счётчик")
        #expect(WidgetType.steps.displayName == "Шаги")
        #expect(WidgetType.battery.displayName == "Батарея")
        #expect(WidgetType.habits.displayName == "Привычки")
        #expect(WidgetType.calendar.displayName == "Календарь")
    }

    // MARK: - Icons

    @Test("All widget types have SF Symbol icons")
    func allTypesHaveIcons() {
        for type in WidgetType.allCases {
            #expect(type.icon.isEmpty == false)
            #expect(type.icon.contains(".") || type.icon.count > 0)
        }
    }

    @Test("Icons are valid SF Symbols names")
    func iconsAreValidSFSymbols() {
        #expect(WidgetType.clock.icon == "clock.fill")
        #expect(WidgetType.stepper.icon == "plusminus.circle.fill")
        #expect(WidgetType.steps.icon == "figure.walk")
        #expect(WidgetType.battery.icon == "battery.100")
    }

    // MARK: - PRO Status

    @Test("Free widgets are correctly marked")
    func freeWidgets() {
        #expect(WidgetType.clock.isPro == false)
        #expect(WidgetType.date.isPro == false)
        #expect(WidgetType.quote.isPro == false)
        #expect(WidgetType.stepper.isPro == false)
        #expect(WidgetType.battery.isPro == false)
    }

    @Test("PRO widgets are correctly marked")
    func proWidgets() {
        #expect(WidgetType.photo.isPro == true)
        #expect(WidgetType.countdown.isPro == true)
        #expect(WidgetType.steps.isPro == true)
        #expect(WidgetType.habits.isPro == true)
        #expect(WidgetType.calendar.isPro == true)
    }

    @Test("Count of free vs PRO widgets")
    func freeVsProCount() {
        let freeCount = WidgetType.allCases.filter { !$0.isPro }.count
        let proCount = WidgetType.allCases.filter { $0.isPro }.count

        #expect(freeCount == 5)
        #expect(proCount == 5)
    }

    // MARK: - Colors

    @Test("All widget types have colors")
    func allTypesHaveColors() {
        for type in WidgetType.allCases {
            // Just verify it doesn't crash
            _ = type.color
        }
    }

    // MARK: - Codable

    @Test("WidgetType is Codable")
    func widgetTypeCodable() throws {
        let original = WidgetType.stepper
        let encoded = try JSONEncoder().encode(original)
        let decoded = try JSONDecoder().decode(WidgetType.self, from: encoded)

        #expect(original == decoded)
    }

    @Test("All widget types can be encoded and decoded")
    func allTypesCodable() throws {
        for type in WidgetType.allCases {
            let encoded = try JSONEncoder().encode(type)
            let decoded = try JSONDecoder().decode(WidgetType.self, from: encoded)
            #expect(type == decoded)
        }
    }
}
