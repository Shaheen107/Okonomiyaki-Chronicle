

import Foundation
import Combine

final class ReportManager: ObservableObject {
    @Published private(set) var reports: [ReportEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "ReportEntries"
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Init
    init() {
        loadData()
        if reports.isEmpty {
            reports = Self.sampleData()
        }
    }
    
    // MARK: - CRUD Operations
    func add(_ entry: ReportEntry) {
        reports.append(entry)
    }
    
    func update(_ entry: ReportEntry) {
        guard let index = reports.firstIndex(where: { $0.id == entry.id }) else { return }
        reports[index] = entry
    }
    
    func delete(_ entry: ReportEntry) {
        reports.removeAll { $0.id == entry.id }
    }
    
    // MARK: - Persistence
    private func saveData() {
        do {
            let data = try JSONEncoder().encode(reports)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("⚠️ Error saving ReportEntries:", error)
        }
    }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            reports = try JSONDecoder().decode([ReportEntry].self, from: data)
        } catch {
            print("⚠️ Error loading ReportEntries:", error)
        }
    }
    
    // MARK: - Sample Data
    private static func sampleData() -> [ReportEntry] {
        [
            ReportEntry(
                reportTitle: "Q1 Seasonal Flavor Insights",
                periodStart: Calendar.current.date(byAdding: .month, value: -3, to: Date())!,
                periodEnd: Date(),
                totalBatches: 48,
                averageTasteScore: 8.9,
                averageCookTimeMin: 13.2,
                totalIngredientCostJPY: 248000,
                averageCostPerPlateJPY: 410,
                bestSellingStyle: "Osaka",
                topIngredientUsed: "Cabbage",
                sustainabilityScore: 9.2,
                totalRevenueJPY: 780000,
                totalProfitJPY: 532000,
                flavorTrendNotes: "Slight shift toward tangier sauce profiles; pork variants dominate.",
                customerFeedbackHighlights: "Positive remarks on texture consistency and freshness.",
                improvementSuggestions: "Reduce salt levels by 5% for lighter flavor balance.",
                experimentCorrelationFound: true,
                topPerformerRecipe: "Osaka Deluxe Okonomiyaki",
                recordedBy: "Chef Kenta",
                createdAt: Date()
            ),
            ReportEntry(
                reportTitle: "Festival Season Performance Report",
                periodStart: Calendar.current.date(byAdding: .month, value: -6, to: Date())!,
                periodEnd: Calendar.current.date(byAdding: .month, value: -3, to: Date())!,
                totalBatches: 65,
                averageTasteScore: 9.1,
                averageCookTimeMin: 12.5,
                totalIngredientCostJPY: 315000,
                averageCostPerPlateJPY: 395,
                bestSellingStyle: "Hiroshima",
                topIngredientUsed: "Shrimp",
                sustainabilityScore: 8.6,
                totalRevenueJPY: 910000,
                totalProfitJPY: 595000,
                flavorTrendNotes: "Customers preferred layered textures with added seafood toppings.",
                customerFeedbackHighlights: "High appreciation for portion size and visual appeal.",
                improvementSuggestions: "Experiment with alternative oils for enhanced aroma.",
                experimentCorrelationFound: false,
                topPerformerRecipe: "Hiroshima Shrimp Fusion",
                recordedBy: "Analyst Ayumi",
                createdAt: Calendar.current.date(byAdding: .day, value: -15, to: Date())!
            )
        ]
    }
}
