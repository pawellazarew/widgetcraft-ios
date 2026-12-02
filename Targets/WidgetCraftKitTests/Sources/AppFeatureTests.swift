import ComposableArchitecture
import Testing
@testable import WidgetCraftKit

@Suite("AppFeature Tests")
struct AppFeatureTests {

    // MARK: - Initial State

    @Test("Initial state has all widget types")
    func initialStateWidgetTypes() async {
        let store = TestStore(initialState: AppFeature.State()) {
            AppFeature()
        }

        #expect(store.state.widgetTypes.count == 10)
    }

    @Test("Initial state loads steps goal from storage")
    func initialStateStepsGoal() async {
        // Note: stepsGoal comes from SharedStorage, so it may not be default
        // This test verifies it loads some valid value
        let store = TestStore(initialState: AppFeature.State()) {
            AppFeature()
        }

        #expect(store.state.stepsGoal >= 1000)
        #expect(store.state.stepsGoal <= 50000)
    }

    // MARK: - Add Stepper

    @Test("Add stepper opens editor")
    @MainActor
    func addStepperOpensEditor() async {
        let store = TestStore(initialState: AppFeature.State()) {
            AppFeature()
        }

        await store.send(.addStepperTapped) {
            $0.stepperEditor = StepperEditorFeature.State(config: .default)
        }
    }

    // MARK: - Edit Stepper

    @Test("Edit stepper opens editor with config")
    @MainActor
    func editStepperOpensEditor() async {
        let config = StepperConfig(name: "Test", value: 42)
        let store = TestStore(initialState: AppFeature.State()) {
            AppFeature()
        }

        await store.send(.editStepperTapped(config)) {
            $0.stepperEditor = StepperEditorFeature.State(config: config)
        }
    }

    // MARK: - Steps Goal

    @Test("Steps goal can be changed")
    @MainActor
    func stepsGoalChanged() async {
        var initialState = AppFeature.State()
        initialState.stepsGoal = 10_000 // Force initial value

        let store = TestStore(initialState: initialState) {
            AppFeature()
        }

        await store.send(.stepsGoalChanged(20_000)) {
            $0.stepsGoal = 20_000
        }
    }
}

// MARK: - StepperEditorFeature Tests

@Suite("StepperEditorFeature Tests")
struct StepperEditorFeatureTests {

    @Test("Initial state has config")
    func initialStateHasConfig() {
        let config = StepperConfig(name: "Test", value: 100)
        let state = StepperEditorFeature.State(config: config)

        #expect(state.config.name == "Test")
        #expect(state.config.value == 100)
    }

    @Test("Binding updates config name")
    @MainActor
    func bindingUpdatesName() async {
        var config = StepperConfig()
        let store = TestStore(initialState: StepperEditorFeature.State(config: config)) {
            StepperEditorFeature()
        }

        config.name = "New Name"
        await store.send(.binding(.set(\.config.name, "New Name"))) {
            $0.config.name = "New Name"
        }
    }

    @Test("Binding updates config value")
    @MainActor
    func bindingUpdatesValue() async {
        let store = TestStore(initialState: StepperEditorFeature.State(config: .default)) {
            StepperEditorFeature()
        }

        await store.send(.binding(.set(\.config.value, 50))) {
            $0.config.value = 50
        }
    }

    @Test("Binding updates min value")
    @MainActor
    func bindingUpdatesMinValue() async {
        let store = TestStore(initialState: StepperEditorFeature.State(config: .default)) {
            StepperEditorFeature()
        }

        await store.send(.binding(.set(\.config.minValue, -500))) {
            $0.config.minValue = -500
        }
    }

    @Test("Binding updates max value")
    @MainActor
    func bindingUpdatesMaxValue() async {
        let store = TestStore(initialState: StepperEditorFeature.State(config: .default)) {
            StepperEditorFeature()
        }

        await store.send(.binding(.set(\.config.maxValue, 500))) {
            $0.config.maxValue = 500
        }
    }
}
