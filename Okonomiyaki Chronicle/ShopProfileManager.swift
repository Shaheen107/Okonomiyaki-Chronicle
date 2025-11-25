
import Foundation
import Combine

final class ShopProfileManager: ObservableObject {
    @Published private(set) var shops: [ShopProfileEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "ShopProfileEntries"
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Init
    init() {
        loadData()
        if shops.isEmpty {
            shops = Self.sampleData()
        }
    }
    
    // MARK: - CRUD Operations
    func add(_ entry: ShopProfileEntry) {
        shops.append(entry)
    }
    
    func update(_ entry: ShopProfileEntry) {
        guard let index = shops.firstIndex(where: { $0.id == entry.id }) else { return }
        shops[index] = entry
    }
    
    func delete(_ entry: ShopProfileEntry) {
        shops.removeAll { $0.id == entry.id }
    }
    
    // MARK: - Persistence
    private func saveData() {
        do {
            let data = try JSONEncoder().encode(shops)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("⚠️ Error saving ShopProfileEntries:", error)
        }
    }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            shops = try JSONDecoder().decode([ShopProfileEntry].self, from: data)
        } catch {
            print("⚠️ Error loading ShopProfileEntries:", error)
        }
    }
    
    // MARK: - Sample Data
    private static func sampleData() -> [ShopProfileEntry] {
        [
            ShopProfileEntry(
                shopName: "Osaka Griddle House",
                chefName: "Takeshi Mori",
                locationPrefecture: "Osaka",
                regionCity: "Namba",
                shopType: "Restaurant",
                specialization: "Okonomiyaki",
                style: "Osaka",
                yearsInOperation: 18,
                customerFootfallPerDay: 220,
                averagePriceJPY: 950.0,
                griddleType: "Cast Iron Teppan",
                oilType: "Vegetable Oil",
                flippingTechnique: "Double Spatula",
                platingStyle: "Layered Stack with Sauce Art",
                specialtySauce: "House Umami Blend",
                signatureDish: "Takeshi’s Supreme Pork Okonomiyaki",
                heritageStory: "Family-run for three generations, preserving Osaka’s true street flavor.",
                ratingOutOf10: 9.3,
                lastVisited: Date(),
                notes: "Best served with draft beer; lively ambience."
            ),
            ShopProfileEntry(
                shopName: "Hiroshima Fusion Grill",
                chefName: "Aiko Tanaka",
                locationPrefecture: "Hiroshima",
                regionCity: "Hondori",
                shopType: "Family-run",
                specialization: "Monjayaki",
                style: "Hiroshima",
                yearsInOperation: 12,
                customerFootfallPerDay: 150,
                averagePriceJPY: 1100.0,
                griddleType: "Steel Teppan",
                oilType: "Canola Oil",
                flippingTechnique: "Slide and Fold",
                platingStyle: "Crispy Bottom Layer with Toppings",
                specialtySauce: "Sweet-Savory Hiroshima Glaze",
                signatureDish: "Aiko’s Shrimp Monja Delight",
                heritageStory: "Inspired by her grandmother’s recipes and local market culture.",
                ratingOutOf10: 9.0,
                lastVisited: Calendar.current.date(byAdding: .day, value: -7, to: Date())!,
                notes: "Warm atmosphere; try evening batches for best texture."
            )
        ]
    }
}
