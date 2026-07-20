import Foundation
import Testing
@testable import FallacyContent

@Suite struct FallacyContentTests {
    @Test func bankDecodesAndIsWellFormed() throws {
        let all = try QuestionBank.all()
        #expect(all.count >= 30)
        #expect(Set(all.map(\.id)).count == all.count)
        for question in all {
            #expect(question.options.count == 4, "\(question.id) needs 4 options")
            #expect(question.options.filter(\.correct).count == 1, "\(question.id) needs exactly one correct option")
            #expect((1...3).contains(question.tier), "\(question.id): MVP ships tiers 1–3 only")
            #expect(!question.why.isEmpty && !question.theory.isEmpty, "\(question.id) needs why + theory")
        }
    }

    @Test func mvpCategoriesEachCoverTheInoculationLadder() throws {
        let all = try QuestionBank.all()
        let categories = try QuestionBank.categories()
        #expect(categories == [
            "Everyday conversations", "Debates and arguments",
            "Public speeches and news", "Ads and marketing",
        ])
        for category in categories {
            let tiers = Set(all.filter { $0.category == category }.map(\.tier))
            #expect(tiers == [1, 2, 3], "\(category) must span tiers 1–3")
        }
    }

    @Test func newsTier3QuestionsCiteSources() throws {
        let sourced = try QuestionBank.all()
            .filter { $0.category == "Public speeches and news" && $0.tier == 3 }
        #expect(!sourced.isEmpty)
        for question in sourced {
            #expect(question.sourceUrl?.hasPrefix("http") == true, "\(question.id) needs a source_url (PRD §10)")
        }
    }

    @Test func scoringMatchesPRDFormula() {
        #expect(Scoring.points(correct: true, timeRemainingFraction: 1.0) == 200)
        #expect(Scoring.points(correct: true, timeRemainingFraction: 0.5) == 150)
        #expect(Scoring.points(correct: true, timeRemainingFraction: 0.0) == 100)
        #expect(Scoring.points(correct: false, timeRemainingFraction: 1.0) == 0)
        #expect(Scoring.points(correct: true, timeRemainingFraction: 2.0) == 200)
    }

    @Test func fallacyDexDecodesAndIsWellFormed() throws {
        let fallacies = try FallacyBank.all()
        #expect(fallacies.count >= 21)
        #expect(Set(fallacies.map(\.id)).count == fallacies.count)
        for fallacy in fallacies {
            #expect(!fallacy.name.isEmpty, "\(fallacy.id)")
            #expect(["A", "B", "C", "D", "E", "F"].contains(fallacy.track), "\(fallacy.id)")
            #expect(!fallacy.shortDefinition.isEmpty && !fallacy.howToSpot.isEmpty
                    && !fallacy.example.isEmpty && !fallacy.notAFallacyWhen.isEmpty
                    && !fallacy.theoryBlurb.isEmpty, "\(fallacy.id) has an empty dex field")
        }
    }

    @Test func questionsAndFallacyDexCrossReference() throws {
        let dexIds = Set(try FallacyBank.all().map(\.id))
        let questionIds = Set(try QuestionBank.all().map(\.fallacyId))
        #expect(questionIds.subtracting(dexIds).isEmpty, "questions reference missing dex entries")
        #expect(dexIds.subtracting(questionIds).isEmpty, "dex entries would have empty drills")
    }

    @Test func drillReturnsOnlyMatchingTierOrderedQuestions() throws {
        let drill = try QuestionBank.drill(fallacyId: "appeal-to-authority")
        #expect(!drill.isEmpty)
        #expect(drill.allSatisfy { $0.fallacyId == "appeal-to-authority" })
        #expect(drill.map(\.tier) == drill.map(\.tier).sorted())
        #expect(drill.allSatisfy { $0.options.filter(\.correct).count == 1 })
    }

    @Test func roundIsSingleCategoryTierOrderedWithOneCorrectOption() throws {
        let round = try QuestionBank.round(category: "Ads and marketing")
        #expect(!round.isEmpty && round.count <= 10)
        #expect(round.allSatisfy { $0.category == "Ads and marketing" })
        #expect(round.map(\.tier) == round.map(\.tier).sorted())
        #expect(round.allSatisfy { $0.options.filter(\.correct).count == 1 })
    }
}
