import ComposableArchitecture
import SwiftUI
import WidgetCraftKit

struct AppView: View {
    @Bindable var store: StoreOf<AppFeature>

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    headerSection

                    // Widgets Grid
                    widgetsSection

                    // Steppers
                    steppersSection

                    // Steps Goal
                    stepsGoalSection

                    // Pro Banner
                    if !store.isPro {
                        proBanner
                    }
                }
                .padding()
            }
            .navigationTitle("WidgetCraft")
            .onAppear {
                store.send(.onAppear)
            }
            .sheet(item: $store.scope(state: \.stepperEditor, action: \.stepperEditor)) { editorStore in
                StepperEditorView(store: editorStore)
            }
        }
    }

    // MARK: - Sections

    private var headerSection: some View {
        VStack(spacing: 8) {
            Text("Добавь виджеты на домашний экран")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
    }

    private var widgetsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Виджеты")
                .font(.headline)

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                ForEach(store.widgetTypes) { type in
                    WidgetTypeCard(type: type, isPro: store.isPro)
                        .onTapGesture {
                            store.send(.widgetTapped(type))
                        }
                }
            }
        }
    }

    private var steppersSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Мои счётчики")
                    .font(.headline)

                Spacer()

                Button {
                    store.send(.addStepperTapped)
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            }

            if store.steppers.isEmpty {
                Text("Нет счётчиков. Нажми + чтобы создать.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding()
            } else {
                ForEach(store.steppers) { stepper in
                    StepperRow(config: stepper)
                        .onTapGesture {
                            store.send(.editStepperTapped(stepper))
                        }
                        .swipeActions {
                            Button(role: .destructive) {
                                store.send(.deleteStepperTapped(stepper))
                            } label: {
                                Image(systemName: "trash")
                            }
                        }
                }
            }
        }
    }

    private var stepsGoalSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Цель шагов")
                .font(.headline)

            HStack {
                Image(systemName: "figure.walk")
                    .foregroundStyle(.cyan)

                Stepper(
                    "\(store.stepsGoal.formatted()) шагов",
                    value: Binding(
                        get: { store.stepsGoal },
                        set: { store.send(.stepsGoalChanged($0)) }
                    ),
                    in: 1000...50000,
                    step: 1000
                )
            }
            .padding()
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    private var proBanner: some View {
        Button {
            store.send(.purchaseProTapped)
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Unlock PRO")
                        .font(.headline)

                    Text("Все виджеты без ограничений")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text("$14.99")
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.orange)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
            .padding()
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Widget Type Card

struct WidgetTypeCard: View {
    let type: WidgetType
    let isPro: Bool

    var body: some View {
        VStack(spacing: 8) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: type.icon)
                    .font(.largeTitle)
                    .foregroundStyle(type.color)
                    .frame(width: 60, height: 60)
                    .background(type.color.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                if type.isPro && !isPro {
                    Image(systemName: "lock.fill")
                        .font(.caption2)
                        .padding(4)
                        .background(.orange)
                        .foregroundStyle(.white)
                        .clipShape(Circle())
                        .offset(x: 4, y: -4)
                }
            }

            Text(type.displayName)
                .font(.caption)
                .lineLimit(1)
        }
    }
}

// MARK: - Stepper Row

struct StepperRow: View {
    let config: StepperConfig

    var body: some View {
        HStack {
            Image(systemName: "plusminus.circle.fill")
                .font(.title2)
                .foregroundStyle(config.color)

            VStack(alignment: .leading, spacing: 2) {
                Text(config.name)
                    .font(.headline)

                Text("Значение: \(config.value)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.tertiary)
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - Stepper Editor View

struct StepperEditorView: View {
    @Bindable var store: StoreOf<StepperEditorFeature>
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Основное") {
                    TextField("Название", text: $store.config.name)

                    HStack {
                        Text("Текущее значение")
                        Spacer()
                        TextField("", value: $store.config.value, format: .number)
                            .keyboardType(.numbersAndPunctuation)
                            .multilineTextAlignment(.trailing)
                    }
                }

                Section("Лимиты") {
                    HStack {
                        Text("Минимум")
                        Spacer()
                        TextField("", value: $store.config.minValue, format: .number)
                            .keyboardType(.numbersAndPunctuation)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Text("Максимум")
                        Spacer()
                        TextField("", value: $store.config.maxValue, format: .number)
                            .keyboardType(.numbersAndPunctuation)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Text("Шаг")
                        Spacer()
                        TextField("", value: $store.config.step, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }
                }
            }
            .navigationTitle("Редактор")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") {
                        store.send(.cancelTapped)
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Сохранить") {
                        store.send(.saveTapped)
                    }
                }
            }
        }
    }
}

#Preview {
    AppView(
        store: Store(initialState: AppFeature.State()) {
            AppFeature()
        }
    )
}
