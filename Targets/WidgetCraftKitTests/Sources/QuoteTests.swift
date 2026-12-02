import Testing
@testable import WidgetCraftKit

@Suite("Quote Tests")
struct QuoteTests {

    // MARK: - Initialization

    @Test("Quote initialization")
    func quoteInit() {
        let quote = Quote(
            text: "Test quote",
            author: "Test Author",
            category: .motivation
        )

        #expect(quote.text == "Test quote")
        #expect(quote.author == "Test Author")
        #expect(quote.category == .motivation)
    }

    @Test("Quote without author")
    func quoteWithoutAuthor() {
        let quote = Quote(text: "Anonymous quote", category: .wisdom)

        #expect(quote.author == nil)
    }

    // MARK: - Default Quotes

    @Test("Default quotes not empty")
    func defaultQuotesNotEmpty() {
        #expect(Quote.defaultQuotes.isEmpty == false)
        #expect(Quote.defaultQuotes.count >= 20)
    }

    @Test("Default quotes have all categories")
    func defaultQuotesHaveAllCategories() {
        let categories = Set(Quote.defaultQuotes.map { $0.category })

        #expect(categories.contains(.motivation))
        #expect(categories.contains(.productivity))
        #expect(categories.contains(.wisdom))
    }

    // MARK: - Random Quote

    @Test("Random quote returns a quote")
    func randomQuoteReturns() {
        let quote = Quote.random()

        #expect(quote.text.isEmpty == false)
    }

    @Test("Random quote with category filter")
    func randomQuoteWithCategory() {
        let quote = Quote.random(category: .motivation)

        #expect(quote.category == .motivation)
    }

    @Test("Random quote with nil category returns any")
    func randomQuoteWithNilCategory() {
        let quote = Quote.random(category: nil)

        #expect(Quote.defaultQuotes.contains { $0.id == quote.id })
    }

    // MARK: - Quote Category

    @Test("Category display names")
    func categoryDisplayNames() {
        #expect(QuoteCategory.motivation.displayName == "Мотивация")
        #expect(QuoteCategory.productivity.displayName == "Продуктивность")
        #expect(QuoteCategory.love.displayName == "Любовь")
        #expect(QuoteCategory.humor.displayName == "Юмор")
        #expect(QuoteCategory.wisdom.displayName == "Мудрость")
    }

    @Test("All categories are represented")
    func allCategoriesRepresented() {
        #expect(QuoteCategory.allCases.count == 5)
    }
}
