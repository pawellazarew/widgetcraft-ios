import Testing
@testable import WidgetCraftKit

@Suite("StepsData Tests")
struct StepsDataTests {

    // MARK: - Progress Calculation

    @Test("Progress at zero steps")
    func progressAtZero() {
        let data = StepsData(steps: 0, goal: 10_000)

        #expect(data.progress == 0.0)
        #expect(data.percentage == 0)
    }

    @Test("Progress at half goal")
    func progressAtHalf() {
        let data = StepsData(steps: 5_000, goal: 10_000)

        #expect(data.progress == 0.5)
        #expect(data.percentage == 50)
    }

    @Test("Progress at goal")
    func progressAtGoal() {
        let data = StepsData(steps: 10_000, goal: 10_000)

        #expect(data.progress == 1.0)
        #expect(data.percentage == 100)
    }

    @Test("Progress capped at 100%")
    func progressCappedAt100() {
        let data = StepsData(steps: 15_000, goal: 10_000)

        #expect(data.progress == 1.0)
        #expect(data.percentage == 100)
    }

    @Test("Progress with zero goal returns zero")
    func progressWithZeroGoal() {
        let data = StepsData(steps: 5_000, goal: 0)

        #expect(data.progress == 0.0)
    }

    // MARK: - Formatting

    @Test("Formatted steps with thousands separator")
    func formattedSteps() {
        let data = StepsData(steps: 7_432, goal: 10_000)

        #expect(data.formattedSteps == "7,432")
    }

    @Test("Formatted goal in thousands")
    func formattedGoalThousands() {
        let data = StepsData(steps: 0, goal: 10_000)

        #expect(data.formattedGoal == "10k")
    }

    @Test("Formatted goal below thousand")
    func formattedGoalBelowThousand() {
        let data = StepsData(steps: 0, goal: 500)

        #expect(data.formattedGoal == "500")
    }

    @Test("Formatted steps with large number")
    func formattedLargeSteps() {
        let data = StepsData(steps: 25_432, goal: 30_000)

        #expect(data.formattedSteps == "25,432")
        #expect(data.formattedGoal == "30k")
    }

    // MARK: - Placeholder

    @Test("Placeholder has expected values")
    func placeholderValues() {
        let placeholder = StepsData.placeholder

        #expect(placeholder.steps == 7432)
        #expect(placeholder.goal == 10000)
    }
}
