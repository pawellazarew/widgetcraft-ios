import Foundation
import SwiftUI
import UIKit

/// Конфигурация виджета-счётчика (Stepper)
public struct StepperConfig: Codable, Equatable, Identifiable {
    public let id: UUID
    public var name: String
    public var value: Int64
    public var minValue: Int64
    public var maxValue: Int64
    public var step: Int64
    public var colorHex: String

    public init(
        id: UUID = UUID(),
        name: String = "Counter",
        value: Int64 = 0,
        minValue: Int64 = -100,
        maxValue: Int64 = 100,
        step: Int64 = 1,
        colorHex: String = "#007AFF"
    ) {
        self.id = id
        self.name = name
        self.value = value
        self.minValue = minValue
        self.maxValue = maxValue
        self.step = step
        self.colorHex = colorHex
    }

    public var color: Color {
        Color(hex: colorHex) ?? .blue
    }

    public var canIncrement: Bool {
        value + step <= maxValue
    }

    public var canDecrement: Bool {
        value - step >= minValue
    }

    public mutating func increment() {
        if canIncrement {
            value += step
        }
    }

    public mutating func decrement() {
        if canDecrement {
            value -= step
        }
    }

    public mutating func reset() {
        value = 0
    }
}

// MARK: - Color Hex Extension

public extension Color {
    init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        guard Scanner(string: hexSanitized).scanHexInt64(&rgb) else { return nil }

        let r = Double((rgb & 0xFF0000) >> 16) / 255.0
        let g = Double((rgb & 0x00FF00) >> 8) / 255.0
        let b = Double(rgb & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }

    var hexString: String {
        guard let components = UIColor(self).cgColor.components else { return "#007AFF" }
        let r = Int(components[0] * 255)
        let g = Int(components[1] * 255)
        let b = Int(components[2] * 255)
        return String(format: "#%02X%02X%02X", r, g, b)
    }
}

// MARK: - Default Configs

public extension StepperConfig {
    static let `default` = StepperConfig()

    static let pushups = StepperConfig(
        name: "Отжимания",
        value: 0,
        minValue: 0,
        maxValue: 1000,
        step: 1,
        colorHex: "#FF6B6B"
    )

    static let score = StepperConfig(
        name: "Счёт",
        value: 0,
        minValue: Int64.min,
        maxValue: Int64.max,
        step: 1,
        colorHex: "#4ECDC4"
    )
}
