import ComposableArchitecture
import Foundation

@Reducer
public struct AppFeature {
    @ObservableState
    public struct State: Equatable {
        public var widgetTypes: [WidgetType] = WidgetType.allCases
        public var steppers: [StepperConfig] = []
        public var stepsGoal: Int = 10_000
        public var isPro: Bool = false

        @Presents public var stepperEditor: StepperEditorFeature.State?

        public init() {
            self.steppers = SharedStorage.shared.loadSteppers()
            self.stepsGoal = SharedStorage.shared.stepsGoal
        }
    }

    public enum Action: Equatable {
        case onAppear
        case widgetTapped(WidgetType)
        case addStepperTapped
        case editStepperTapped(StepperConfig)
        case deleteStepperTapped(StepperConfig)
        case stepperEditor(PresentationAction<StepperEditorFeature.Action>)
        case stepsGoalChanged(Int)
        case purchaseProTapped
    }

    public init() {}

    public var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                state.steppers = SharedStorage.shared.loadSteppers()
                return .none

            case .widgetTapped:
                // Handle widget selection (could show info/settings)
                return .none

            case .addStepperTapped:
                state.stepperEditor = StepperEditorFeature.State(config: .default)
                return .none

            case let .editStepperTapped(config):
                state.stepperEditor = StepperEditorFeature.State(config: config)
                return .none

            case let .deleteStepperTapped(config):
                state.steppers.removeAll { $0.id == config.id }
                SharedStorage.shared.saveSteppers(state.steppers)
                return .none

            case .stepperEditor(.presented(.saveTapped)):
                if let editor = state.stepperEditor {
                    SharedStorage.shared.updateStepper(editor.config)
                    state.steppers = SharedStorage.shared.loadSteppers()
                }
                state.stepperEditor = nil
                return .none

            case .stepperEditor(.dismiss):
                state.stepperEditor = nil
                return .none

            case .stepperEditor:
                return .none

            case let .stepsGoalChanged(goal):
                state.stepsGoal = goal
                SharedStorage.shared.stepsGoal = goal
                return .none

            case .purchaseProTapped:
                // TODO: Implement StoreKit
                return .none
            }
        }
        .ifLet(\.$stepperEditor, action: \.stepperEditor) {
            StepperEditorFeature()
        }
    }
}

// MARK: - Stepper Editor Feature

@Reducer
public struct StepperEditorFeature {
    @ObservableState
    public struct State: Equatable {
        public var config: StepperConfig

        public init(config: StepperConfig) {
            self.config = config
        }
    }

    public enum Action: Equatable, BindableAction {
        case binding(BindingAction<State>)
        case saveTapped
        case cancelTapped
    }

    public init() {}

    public var body: some ReducerOf<Self> {
        BindingReducer()
        Reduce { state, action in
            switch action {
            case .binding:
                return .none
            case .saveTapped, .cancelTapped:
                return .none
            }
        }
    }
}
