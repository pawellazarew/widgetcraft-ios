import Testing
@testable import WidgetCraftKit

@Suite("StepperConfig Tests")
struct StepperConfigTests {

    // MARK: - Initialization

    @Test("Default initialization")
    func defaultInit() {
        let config = StepperConfig()

        #expect(config.name == "Counter")
        #expect(config.value == 0)
        #expect(config.minValue == -100)
        #expect(config.maxValue == 100)
        #expect(config.step == 1)
    }

    @Test("Custom initialization")
    func customInit() {
        let config = StepperConfig(
            name: "Pushups",
            value: 50,
            minValue: 0,
            maxValue: 1000,
            step: 5
        )

        #expect(config.name == "Pushups")
        #expect(config.value == 50)
        #expect(config.minValue == 0)
        #expect(config.maxValue == 1000)
        #expect(config.step == 5)
    }

    // MARK: - Increment

    @Test("Increment within bounds")
    func incrementWithinBounds() {
        var config = StepperConfig(value: 50, maxValue: 100)

        config.increment()

        #expect(config.value == 51)
    }

    @Test("Increment at max value does nothing")
    func incrementAtMax() {
        var config = StepperConfig(value: 100, maxValue: 100)

        config.increment()

        #expect(config.value == 100)
    }

    @Test("Increment with custom step")
    func incrementWithStep() {
        var config = StepperConfig(value: 0, maxValue: 100, step: 10)

        config.increment()

        #expect(config.value == 10)
    }

    @Test("Increment respects max boundary with step")
    func incrementRespectsMaxWithStep() {
        var config = StepperConfig(value: 95, maxValue: 100, step: 10)

        #expect(config.canIncrement == false)
        config.increment()
        #expect(config.value == 95)
    }

    // MARK: - Decrement

    @Test("Decrement within bounds")
    func decrementWithinBounds() {
        var config = StepperConfig(value: 50, minValue: 0)

        config.decrement()

        #expect(config.value == 49)
    }

    @Test("Decrement at min value does nothing")
    func decrementAtMin() {
        var config = StepperConfig(value: -100, minValue: -100)

        config.decrement()

        #expect(config.value == -100)
    }

    @Test("Decrement with custom step")
    func decrementWithStep() {
        var config = StepperConfig(value: 100, minValue: 0, step: 25)

        config.decrement()

        #expect(config.value == 75)
    }

    // MARK: - Reset

    @Test("Reset sets value to zero")
    func resetToZero() {
        var config = StepperConfig(value: 42)

        config.reset()

        #expect(config.value == 0)
    }

    // MARK: - Can Increment/Decrement

    @Test("Can increment when below max")
    func canIncrementBelowMax() {
        let config = StepperConfig(value: 99, maxValue: 100, step: 1)

        #expect(config.canIncrement == true)
    }

    @Test("Cannot increment when at max")
    func cannotIncrementAtMax() {
        let config = StepperConfig(value: 100, maxValue: 100)

        #expect(config.canIncrement == false)
    }

    @Test("Can decrement when above min")
    func canDecrementAboveMin() {
        let config = StepperConfig(value: -99, minValue: -100, step: 1)

        #expect(config.canDecrement == true)
    }

    @Test("Cannot decrement when at min")
    func cannotDecrementAtMin() {
        let config = StepperConfig(value: -100, minValue: -100)

        #expect(config.canDecrement == false)
    }

    // MARK: - Int64 Limits

    @Test("Supports Int64 max value")
    func supportsInt64Max() {
        let config = StepperConfig(
            value: Int64.max - 1,
            minValue: Int64.min,
            maxValue: Int64.max
        )

        #expect(config.canIncrement == true)
    }

    @Test("Supports Int64 min value")
    func supportsInt64Min() {
        let config = StepperConfig(
            value: Int64.min + 1,
            minValue: Int64.min,
            maxValue: Int64.max
        )

        #expect(config.canDecrement == true)
    }

    @Test("Handles large numbers")
    func handlesLargeNumbers() {
        var config = StepperConfig(
            value: 1_000_000_000_000,
            minValue: 0,
            maxValue: 9_223_372_036_854_775_807, // Int64.max
            step: 1_000_000
        )

        config.increment()

        #expect(config.value == 1_000_001_000_000)
    }
}
