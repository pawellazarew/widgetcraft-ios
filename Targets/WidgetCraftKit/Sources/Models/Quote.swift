import Foundation

public struct Quote: Codable, Equatable, Identifiable {
    public let id: UUID
    public let text: String
    public let author: String?
    public let category: QuoteCategory

    public init(
        id: UUID = UUID(),
        text: String,
        author: String? = nil,
        category: QuoteCategory = .motivation
    ) {
        self.id = id
        self.text = text
        self.author = author
        self.category = category
    }
}

public enum QuoteCategory: String, Codable, CaseIterable {
    case motivation
    case productivity
    case love
    case humor
    case wisdom

    public var displayName: String {
        switch self {
        case .motivation: return "Мотивация"
        case .productivity: return "Продуктивность"
        case .love: return "Любовь"
        case .humor: return "Юмор"
        case .wisdom: return "Мудрость"
        }
    }
}

// MARK: - Default Quotes

public extension Quote {
    static let defaultQuotes: [Quote] = [
        // Мотивация
        Quote(text: "Начни делать то, что необходимо, затем то, что возможно, и вдруг ты уже делаешь невозможное.", author: "Франциск Ассизский", category: .motivation),
        Quote(text: "Успех — это способность идти от неудачи к неудаче, не теряя энтузиазма.", author: "Уинстон Черчилль", category: .motivation),
        Quote(text: "Единственный способ делать великую работу — любить то, что ты делаешь.", author: "Стив Джобс", category: .motivation),
        Quote(text: "Не бойся идти медленно, бойся стоять на месте.", author: nil, category: .motivation),
        Quote(text: "Каждый день — это новый шанс изменить свою жизнь.", author: nil, category: .motivation),
        Quote(text: "Ты сильнее, чем думаешь.", author: nil, category: .motivation),
        Quote(text: "Мечты не работают, пока не работаешь ты.", author: nil, category: .motivation),
        Quote(text: "Сделай сегодня то, что другие не хотят, завтра будешь жить так, как другие не могут.", author: nil, category: .motivation),

        // Продуктивность
        Quote(text: "Фокусируйся на прогрессе, а не на совершенстве.", author: nil, category: .productivity),
        Quote(text: "Планируй свою работу и работай по плану.", author: nil, category: .productivity),
        Quote(text: "Время — это единственный ресурс, который нельзя купить.", author: nil, category: .productivity),
        Quote(text: "Маленькие шаги каждый день приводят к большим результатам.", author: nil, category: .productivity),
        Quote(text: "Дисциплина — это мост между целями и достижениями.", author: "Джим Рон", category: .productivity),

        // Мудрость
        Quote(text: "Знание — сила.", author: "Фрэнсис Бэкон", category: .wisdom),
        Quote(text: "Жизнь — это то, что происходит, пока ты строишь планы.", author: "Джон Леннон", category: .wisdom),
        Quote(text: "Будь изменением, которое хочешь видеть в мире.", author: "Махатма Ганди", category: .wisdom),
        Quote(text: "Счастье — это не станция назначения, а способ путешествовать.", author: nil, category: .wisdom),

        // Любовь
        Quote(text: "Любовь — это когда счастье другого человека важнее твоего собственного.", author: nil, category: .love),
        Quote(text: "Самое важное — любить и быть любимым.", author: nil, category: .love),

        // Юмор
        Quote(text: "Я не ленивый, я на энергосберегающем режиме.", author: nil, category: .humor),
        Quote(text: "Понедельник — это маленькая пятница для оптимистов.", author: nil, category: .humor),
    ]

    static func random(category: QuoteCategory? = nil) -> Quote {
        let filtered = category.map { cat in
            defaultQuotes.filter { $0.category == cat }
        } ?? defaultQuotes

        return filtered.randomElement() ?? defaultQuotes[0]
    }
}
