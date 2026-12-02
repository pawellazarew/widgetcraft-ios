# WidgetCraft

Приложение для создания кастомных виджетов на iOS Home Screen без программирования.

## Возможности

### Готовые виджеты
- **Часы** — аналоговые и цифровые
- **Цитаты** — мотивационные цитаты по категориям
- **Счётчик** — интерактивный счётчик с кнопками +/-
- **Шаги** — шаги из HealthKit
- **Батарея** — уровень заряда устройства

### Custom Widget Builder (в разработке)
Визуальный конструктор виджетов:
- **Drag-and-drop UI** — собирай виджет из готовых компонентов (Text, Image, Icon, Button, Stacks)
- **Logic Blocks** — добавляй логику без кода (переменные, условия, математика)
- **HTTP Requests** — получай данные из интернета (погода, курсы, API)
- **Tap Actions** — настраивай действия при нажатии (Open URL, Run Logic)

## Технологии

| Компонент | Технология |
|-----------|------------|
| Language | Swift 5.9+ |
| UI | SwiftUI |
| Architecture | [ComposableArchitecture (TCA)](https://github.com/pointfreeco/swift-composable-architecture) |
| Widgets | WidgetKit + AppIntents |
| Build System | [Tuist](https://tuist.io) |
| Min iOS | 17.0 |

## Установка

### Требования
- macOS 14.0+
- Xcode 15.0+
- [Tuist](https://tuist.io) 4.0+

### Шаги

```bash
# Клонировать репозиторий
git clone https://github.com/pawellazarew/WidgetCraft.git
cd WidgetCraft

# Установить Tuist (если ещё не установлен)
curl -Ls https://install.tuist.io | bash

# Сгенерировать Xcode проект
tuist generate

# Открыть в Xcode
open WidgetCraft.xcworkspace
```

## Структура проекта

```
WidgetCraft/
├── Project.swift              # Tuist конфигурация
├── Tuist/
│   └── Package.swift          # Зависимости (TCA)
├── Targets/
│   ├── WidgetCraft/           # iOS приложение
│   │   └── Sources/
│   ├── WidgetCraftKit/        # Shared framework (models, features, services)
│   │   └── Sources/
│   ├── WidgetCraftWidgets/    # Widget Extension
│   │   └── Sources/
│   └── WidgetCraftKitTests/   # Unit тесты
│       └── Sources/
└── specs/                     # Spec-Driven Development документация
    └── 001-widget-builder/    # Custom Widget Builder feature
```

## Разработка

### Архитектура TCA

Проект использует The Composable Architecture:

```swift
@Reducer
struct FeatureName {
    @ObservableState
    struct State: Equatable { }

    enum Action { }

    var body: some ReducerOf<Self> {
        Reduce { state, action in
            // ...
        }
    }
}
```

### Тестирование

```bash
# Запуск тестов через Tuist
tuist test

# Или в Xcode
# Cmd+U
```

### Spec-Driven Development

Проект использует [spec-kit](https://github.com/github/spec-kit) для планирования:

```bash
# Документация фичи
specs/001-widget-builder/
├── spec.md          # Спецификация (user stories, requirements)
├── plan.md          # План реализации
├── tasks.md         # Задачи для имплементации
├── data-model.md    # Модели данных
├── research.md      # Исследование
└── contracts/       # API контракты
```

## Принципы

1. **Widget-First** — каждая фича начинается как виджет
2. **TCA Architecture** — единый паттерн для всего кода
3. **Test-First (TDD)** — тесты пишутся до реализации
4. **Local-First** — всё работает offline
5. **User-Centric** — понятно без технического опыта

## Лицензия

MIT

## Автор

Pavel Lazarev — [@pawellazarew](https://github.com/pawellazarew)
