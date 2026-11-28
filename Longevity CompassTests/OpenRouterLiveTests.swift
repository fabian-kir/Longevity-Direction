import UIKit
import XCTest
@testable import Longevity_Compass

/// Real requests to OpenRouter through the app's own client and parsers.
/// Skipped unless a key is passed in, so normal test runs stay offline and free:
///
///     TEST_RUNNER_OPENROUTER_LIVE_KEY=sk-or-… xcodebuild test \
///       -only-testing:"Longevity CompassTests/OpenRouterLiveTests" …
///
/// Optional `TEST_RUNNER_OPENROUTER_LIVE_OUT=<dir>` saves the generated icon there.
/// Costs a few cents per run, mostly the image generation.
@MainActor
final class OpenRouterLiveTests: XCTestCase {
    private var suiteName = ""
    private var defaults: UserDefaults!
    private var client: OpenRouterClient!

    override func setUpWithError() throws {
        try super.setUpWithError()
        let env = ProcessInfo.processInfo.environment
        guard let key = env["OPENROUTER_LIVE_KEY"], !key.isEmpty else {
            throw XCTSkip("Set TEST_RUNNER_OPENROUTER_LIVE_KEY to run live OpenRouter tests.")
        }
        suiteName = "OpenRouterLiveTests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)
        let consent = AIDataConsent(defaults: defaults)
        consent.grant()
        let config = URLSessionConfiguration.ephemeral
        config.timeoutIntervalForRequest = 180
        client = OpenRouterClient(consent: consent, session: URLSession(configuration: config), apiKeyProvider: { key })
    }

    override func tearDown() {
        defaults?.removePersistentDomain(forName: suiteName)
        super.tearDown()
    }

    func testMuscleClassification() async throws {
        let result = try await client.classifyExerciseMuscles(exerciseName: "Barbell Back Squat")
        report("muscles", model: result.model, cost: result.costUSD,
               detail: "attempts \(client.lastAttempts), primary \(result.primary) secondary \(result.secondary)")
        XCTAssertTrue(result.primary.contains(.quads) || result.primary.contains(.glutes),
                      "A squat should train quads or glutes, got \(result.primary)")
    }

    func testMealPhotoAnalysis() async throws {
        let analysis = try await MealAnalysisPipeline.analyze(image: Self.mealImage(), openRouter: client)
        let meal = analysis.fingerprint
        report("meal", model: analysis.model, cost: analysis.costUSD,
               detail: "attempts \(client.lastAttempts), \(meal.title ?? "no title"), \(meal.estimatedKcalPer100g.map { "\(Int($0)) kcal/100 g" } ?? "no kcal"), ingredients \(meal.ingredients ?? [])")
        XCTAssertFalse(meal.items.isEmpty, "A plate of spaghetti should be sorted into food categories")
        XCTAssertNotNil(meal.estimatedKcalPer100g, "A plate of spaghetti should get a calorie estimate")
    }

    func testExerciseIconGeneration() async throws {
        let generated = try await client.generateExerciseImage(exerciseName: "Barbell Back Squat")
        let image = try XCTUnwrap(UIImage(data: generated.imageData), "The response must decode as an image")
        report("icon", model: generated.model, cost: generated.costUSD,
               detail: "\(Int(image.size.width))×\(Int(image.size.height)), \(generated.imageData.count) bytes")
        XCTAssertGreaterThan(image.size.width, 0)
        if let dir = ProcessInfo.processInfo.environment["OPENROUTER_LIVE_OUT"] {
            try generated.imageData.write(to: URL(fileURLWithPath: dir).appendingPathComponent("live-icon.png"))
        }
    }

    // MARK: - Helpers

    private func report(_ name: String, model: String, cost: Double, detail: String) {
        print("OPENROUTER-LIVE \(name): model \(model), cost $\(String(format: "%.4f", cost)), \(detail)")
    }

    /// A real-looking meal without bundling a photo: the spaghetti emoji, drawn large.
    private static func mealImage() -> UIImage {
        let size = CGSize(width: 1024, height: 1024)
        return UIGraphicsImageRenderer(size: size).image { context in
            UIColor.white.setFill()
            context.fill(CGRect(origin: .zero, size: size))
            let text = NSAttributedString(string: "🍝", attributes: [.font: UIFont.systemFont(ofSize: 760)])
            let bounds = text.size()
            text.draw(at: CGPoint(x: (size.width - bounds.width) / 2, y: (size.height - bounds.height) / 2))
        }
    }
}
