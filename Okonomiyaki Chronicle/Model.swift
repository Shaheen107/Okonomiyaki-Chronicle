import SwiftUI

struct RecipeEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var recipeName: String
    var styleType: String              // Osaka, Hiroshima, Tokyo, Fusion
    var baseFlourRatioG: Double
    var yamContentG: Double
    var dashiVolumeML: Double
    var eggCount: Int
    var cabbageWeightG: Double
    var proteinType: String            // Pork belly, Shrimp, Squid, etc.
    var toppingCombo: String           // Aonori, Katsuobushi, Mayo
    var sauceType: String
    var oilUsed: String
    var flipCount: Int
    var cookTempC: Double
    var cookDurationMin: Int
    var textureScore: Int
    var tasteRating: Double
    var servingSize: Int
    var experimentNotes: String
    var equipmentUsed: String
    var batchDate: Date
    var createdAt: Date
}

struct IngredientEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var ingredientName: String
    var category: String               // Flour, Sauce, Protein, Vegetable, etc.
    var supplierName: String
    var supplierRegion: String
    var purchaseDate: Date
    var quantityKG: Double
    var unitCostJPY: Double
    var freshnessDays: Int
    var storageCondition: String
    var allergenInfo: String
    var sustainabilityLevel: String    // Local, Organic, Imported
    var originPrefecture: String
    var moisturePercent: Double
    var batchLinked: String
    var reorderThresholdKG: Double
    var lastChecked: Date
    var qualityGrade: String
    var comments: String
    var shelfLifeDays: Int
}

struct ShopProfileEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var shopName: String
    var chefName: String
    var locationPrefecture: String
    var regionCity: String
    var shopType: String               // Street Stall, Restaurant, Family-run
    var specialization: String         // Okonomiyaki, Monjayaki, Teppanyaki mix
    var style: String                  // Osaka, Hiroshima, Tokyo, Modern Fusion
    var yearsInOperation: Int
    var customerFootfallPerDay: Int
    var averagePriceJPY: Double
    var griddleType: String
    var oilType: String
    var flippingTechnique: String
    var platingStyle: String
    var specialtySauce: String
    var signatureDish: String
    var heritageStory: String
    var ratingOutOf10: Double
    var lastVisited: Date
    var notes: String
}

struct ReportEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var reportTitle: String
    var periodStart: Date
    var periodEnd: Date
    var totalBatches: Int
    var averageTasteScore: Double
    var averageCookTimeMin: Double
    var totalIngredientCostJPY: Double
    var averageCostPerPlateJPY: Double
    var bestSellingStyle: String
    var topIngredientUsed: String
    var sustainabilityScore: Double
    var totalRevenueJPY: Double
    var totalProfitJPY: Double
    var flavorTrendNotes: String
    var customerFeedbackHighlights: String
    var improvementSuggestions: String
    var experimentCorrelationFound: Bool
    var topPerformerRecipe: String
    var recordedBy: String
    var createdAt: Date
}


extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
