import SwiftUI

@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct MainTabView: View {
    // MARK: - Shared Managers
    @StateObject private var recipeManager = RecipeManager()
    @StateObject private var ingredientManager = IngredientManager()
    @StateObject private var shopManager = ShopProfileManager()
    @StateObject private var reportManager = ReportManager()
    
    var body: some View {
        TabView {
            // 1️⃣ Recipes Tab
            RecipeListView(manager: recipeManager)
                .tabItem {
                    Label("Recipes", systemImage: "fork.knife.circle.fill")
                }

            // 2️⃣ Ingredients Tab
            IngredientListView(manager: ingredientManager)
                .tabItem {
                    Label("Ingredients", systemImage: "leaf.fill")
                }

            // 3️⃣ Shops Tab
            ShopListView(manager: shopManager)
                .tabItem {
                    Label("Shops", systemImage: "building.2.fill")
                }

            // 4️⃣ Reports Tab
            ReportListView(manager: reportManager)
                .tabItem {
                    Label("Reports", systemImage: "chart.bar.doc.horizontal.fill")
                }
        }
        .accentColor(Color(hex: "66B9E5")) // Your blue accent color
    }
}
