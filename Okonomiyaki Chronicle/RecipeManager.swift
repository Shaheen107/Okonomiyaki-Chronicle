

import Foundation
import Combine

final class RecipeManager: ObservableObject {
    @Published private(set) var recipes: [RecipeEntry] = [] {
        didSet { saveData() }
    }

    private let storageKey = "RecipeEntries"
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Init
    init() {
        loadData()
        if recipes.isEmpty {
            recipes = Self.sampleData()
        }
    }

    // MARK: - CRUD Operations
    func add(_ entry: RecipeEntry) {
        recipes.append(entry)
    }

    func update(_ entry: RecipeEntry) {
        guard let index = recipes.firstIndex(where: { $0.id == entry.id }) else { return }
        recipes[index] = entry
    }

    func delete(_ entry: RecipeEntry) {
        recipes.removeAll { $0.id == entry.id }
    }

    // MARK: - Persistence
    private func saveData() {
        do {
            let data = try JSONEncoder().encode(recipes)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("⚠️ Error saving RecipeEntries:", error)
        }
    }

    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            recipes = try JSONDecoder().decode([RecipeEntry].self, from: data)
        } catch {
            print("⚠️ Error loading RecipeEntries:", error)
        }
    }

    // MARK: - Sample Data
    private static func sampleData() -> [RecipeEntry] {
        [
            RecipeEntry(
                recipeName: "Osaka Classic Okonomiyaki",
                styleType: "Osaka",
                baseFlourRatioG: 180.0,
                yamContentG: 40.0,
                dashiVolumeML: 160.0,
                eggCount: 2,
                cabbageWeightG: 250.0,
                proteinType: "Pork Belly",
                toppingCombo: "Aonori, Mayo, Katsuobushi",
                sauceType: "Traditional Osaka Sauce",
                oilUsed: "Vegetable Oil",
                flipCount: 2,
                cookTempC: 190.0,
                cookDurationMin: 12,
                textureScore: 9,
                tasteRating: 9.5,
                servingSize: 2,
                experimentNotes: "Perfect balance of crisp exterior and soft interior. Great for small griddle.",
                equipmentUsed: "Cast Iron Teppan",
                batchDate: Date(),
                createdAt: Date()
            ),
            RecipeEntry(
                recipeName: "Hiroshima Layered Okonomiyaki",
                styleType: "Hiroshima",
                baseFlourRatioG: 200.0,
                yamContentG: 20.0,
                dashiVolumeML: 150.0,
                eggCount: 1,
                cabbageWeightG: 300.0,
                proteinType: "Shrimp & Noodles",
                toppingCombo: "Bonito Flakes, Special Sauce, Mayo",
                sauceType: "Sweet Hiroshima Sauce",
                oilUsed: "Canola Oil",
                flipCount: 3,
                cookTempC: 180.0,
                cookDurationMin: 15,
                textureScore: 8,
                tasteRating: 8.8,
                servingSize: 3,
                experimentNotes: "Layered texture adds richness; noodles absorb sauce beautifully.",
                equipmentUsed: "Flat Steel Griddle",
                batchDate: Calendar.current.date(byAdding: .day, value: -3, to: Date())!,
                createdAt: Calendar.current.date(byAdding: .day, value: -3, to: Date())!
            )
        ]
    }
}
