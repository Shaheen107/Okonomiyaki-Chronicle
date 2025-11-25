
import Foundation
import Combine

final class IngredientManager: ObservableObject {
    @Published private(set) var ingredients: [IngredientEntry] = [] {
        didSet { saveData() }
    }

    private let storageKey = "IngredientEntries"
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Init
    init() {
        loadData()
        if ingredients.isEmpty {
            ingredients = Self.sampleData()
        }
    }

    // MARK: - CRUD Operations
    func add(_ entry: IngredientEntry) {
        ingredients.append(entry)
    }

    func update(_ entry: IngredientEntry) {
        guard let index = ingredients.firstIndex(where: { $0.id == entry.id }) else { return }
        ingredients[index] = entry
    }

    func delete(_ entry: IngredientEntry) {
        ingredients.removeAll { $0.id == entry.id }
    }

    // MARK: - Persistence
    private func saveData() {
        do {
            let data = try JSONEncoder().encode(ingredients)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("⚠️ Error saving IngredientEntries:", error)
        }
    }

    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            ingredients = try JSONDecoder().decode([IngredientEntry].self, from: data)
        } catch {
            print("⚠️ Error loading IngredientEntries:", error)
        }
    }

    // MARK: - Sample Data
    private static func sampleData() -> [IngredientEntry] {
        [
            IngredientEntry(
                ingredientName: "Okonomiyaki Flour",
                category: "Flour",
                supplierName: "Nisshin Seifun Group",
                supplierRegion: "Osaka",
                purchaseDate: Date(),
                quantityKG: 25.0,
                unitCostJPY: 180.0,
                freshnessDays: 120,
                storageCondition: "Cool, dry place",
                allergenInfo: "Contains wheat",
                sustainabilityLevel: "Local",
                originPrefecture: "Osaka",
                moisturePercent: 12.5,
                batchLinked: "Batch A-2025",
                reorderThresholdKG: 5.0,
                lastChecked: Calendar.current.date(byAdding: .day, value: -3, to: Date())!,
                qualityGrade: "A",
                comments: "Smooth fine blend; perfect for batter texture.",
                shelfLifeDays: 180
            ),
            IngredientEntry(
                ingredientName: "Okonomiyaki Sauce Base",
                category: "Sauce",
                supplierName: "Otafuku Foods",
                supplierRegion: "Hiroshima",
                purchaseDate: Calendar.current.date(byAdding: .day, value: -10, to: Date())!,
                quantityKG: 15.0,
                unitCostJPY: 240.0,
                freshnessDays: 90,
                storageCondition: "Refrigerated after opening",
                allergenInfo: "Soy, Wheat",
                sustainabilityLevel: "Organic",
                originPrefecture: "Hiroshima",
                moisturePercent: 18.0,
                batchLinked: "Batch B-2025",
                reorderThresholdKG: 3.0,
                lastChecked: Calendar.current.date(byAdding: .day, value: -2, to: Date())!,
                qualityGrade: "A+",
                comments: "Rich umami blend with natural sweetness.",
                shelfLifeDays: 150
            )
        ]
    }
}
