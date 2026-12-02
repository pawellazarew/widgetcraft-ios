import Foundation
import HealthKit

public final class HealthKitService {
    public static let shared = HealthKitService()

    private let healthStore = HKHealthStore()
    private let stepType = HKQuantityType(.stepCount)

    private init() {}

    // MARK: - Authorization

    public var isHealthDataAvailable: Bool {
        HKHealthStore.isHealthDataAvailable()
    }

    public func requestAuthorization() async throws {
        guard isHealthDataAvailable else {
            throw HealthKitError.notAvailable
        }

        let typesToRead: Set<HKSampleType> = [stepType]

        try await healthStore.requestAuthorization(toShare: [], read: typesToRead)
    }

    public var isAuthorized: Bool {
        let status = healthStore.authorizationStatus(for: stepType)
        return status == .sharingAuthorized
    }

    // MARK: - Fetch Steps

    public func fetchTodaySteps() async throws -> Int {
        let now = Date()
        let startOfDay = Calendar.current.startOfDay(for: now)

        let predicate = HKQuery.predicateForSamples(
            withStart: startOfDay,
            end: now,
            options: .strictStartDate
        )

        return try await withCheckedThrowingContinuation { continuation in
            let query = HKStatisticsQuery(
                quantityType: stepType,
                quantitySamplePredicate: predicate,
                options: .cumulativeSum
            ) { _, result, error in
                if let error = error {
                    continuation.resume(throwing: error)
                    return
                }

                guard let sum = result?.sumQuantity() else {
                    continuation.resume(returning: 0)
                    return
                }

                let steps = Int(sum.doubleValue(for: .count()))
                continuation.resume(returning: steps)
            }

            healthStore.execute(query)
        }
    }

    public func fetchStepsData(goal: Int) async -> StepsData {
        do {
            let steps = try await fetchTodaySteps()
            return StepsData(steps: steps, goal: goal)
        } catch {
            return StepsData(steps: 0, goal: goal)
        }
    }
}

// MARK: - Errors

public enum HealthKitError: Error, LocalizedError {
    case notAvailable
    case notAuthorized

    public var errorDescription: String? {
        switch self {
        case .notAvailable:
            return "HealthKit недоступен на этом устройстве"
        case .notAuthorized:
            return "Нет доступа к данным здоровья"
        }
    }
}
