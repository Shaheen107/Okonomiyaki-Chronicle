
import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct IngredientAddEditView: View {
    @ObservedObject var manager: IngredientManager
    @Binding var entryToEdit: IngredientEntry?
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - Fields
    @State private var ingredientName = ""
    @State private var category = "Flour"
    @State private var supplierName = ""
    @State private var supplierRegion = ""
    @State private var purchaseDate = Date()
    @State private var quantityKG = ""
    @State private var unitCostJPY = ""
    @State private var freshnessDays = ""
    @State private var storageCondition = "Cool, dry place"
    @State private var allergenInfo = ""
    @State private var sustainabilityLevel = "Local"
    @State private var originPrefecture = ""
    @State private var moisturePercent = ""
    @State private var batchLinked = ""
    @State private var reorderThresholdKG = ""
    @State private var lastChecked = Date()
    @State private var qualityGrade = "A"
    @State private var comments = ""
    @State private var shelfLifeDays = ""
    
    @State private var showAlert = false
    
    // MARK: - Dropdown Options
    private let categoryOptions = ["Flour", "Sauce", "Protein", "Vegetable", "Other"]
    private let sustainabilityOptions = ["Local", "Organic", "Imported"]
    private let storageOptions = ["Cool, dry place", "Refrigerated", "Freezer", "Room Temperature"]
    private let qualityOptions = ["A+", "A", "B", "C"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Ingredient Info")) {
                    TextField("Ingredient Name", text: $ingredientName)
                    Picker("Category", selection: $category) {
                        ForEach(categoryOptions, id: \.self) { Text($0) }
                    }
                    TextField("Supplier Name", text: $supplierName)
                    TextField("Supplier Region", text: $supplierRegion)
                    DatePicker("Purchase Date", selection: $purchaseDate, displayedComponents: .date)
                }

                Section(header: Text("Measurements")) {
                    TextField("Quantity (kg)", text: $quantityKG)
                        .keyboardType(.decimalPad)
                    TextField("Unit Cost (JPY/kg)", text: $unitCostJPY)
                        .keyboardType(.decimalPad)
                    TextField("Freshness (days)", text: $freshnessDays)
                        .keyboardType(.numberPad)
                    Picker("Storage Condition", selection: $storageCondition) {
                        ForEach(storageOptions, id: \.self) { Text($0) }
                    }
                }

                Section(header: Text("Quality & Sustainability")) {
                    Picker("Sustainability Level", selection: $sustainabilityLevel) {
                        ForEach(sustainabilityOptions, id: \.self) { Text($0) }
                    }
                    Picker("Quality Grade", selection: $qualityGrade) {
                        ForEach(qualityOptions, id: \.self) { Text($0) }
                    }
                    TextField("Allergen Info", text: $allergenInfo)
                    TextField("Origin Prefecture", text: $originPrefecture)
                    TextField("Moisture (%)", text: $moisturePercent)
                        .keyboardType(.decimalPad)
                }

                Section(header: Text("Inventory & Notes")) {
                    TextField("Batch Linked", text: $batchLinked)
                    TextField("Reorder Threshold (kg)", text: $reorderThresholdKG)
                        .keyboardType(.decimalPad)
                    DatePicker("Last Checked", selection: $lastChecked, displayedComponents: .date)
                    TextField("Shelf Life (days)", text: $shelfLifeDays)
                        .keyboardType(.numberPad)
                    TextField("Comments", text: $comments)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Ingredient" : "Edit Ingredient")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { saveEntry() }
                }
            }
            .onAppear(perform: populateFields)
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Missing Information"),
                      message: Text("Please fill in all required fields before saving."),
                      dismissButton: .default(Text("OK")))
            }
        }
    }

    // MARK: - Populate Data
    private func populateFields() {
        guard let e = entryToEdit else { return }
        ingredientName = e.ingredientName
        category = e.category
        supplierName = e.supplierName
        supplierRegion = e.supplierRegion
        purchaseDate = e.purchaseDate
        quantityKG = "\(e.quantityKG)"
        unitCostJPY = "\(e.unitCostJPY)"
        freshnessDays = "\(e.freshnessDays)"
        storageCondition = e.storageCondition
        allergenInfo = e.allergenInfo
        sustainabilityLevel = e.sustainabilityLevel
        originPrefecture = e.originPrefecture
        moisturePercent = "\(e.moisturePercent)"
        batchLinked = e.batchLinked
        reorderThresholdKG = "\(e.reorderThresholdKG)"
        lastChecked = e.lastChecked
        qualityGrade = e.qualityGrade
        comments = e.comments
        shelfLifeDays = "\(e.shelfLifeDays)"
    }

    // MARK: - Save
    private func saveEntry() {
        guard !ingredientName.isEmpty,
              let qty = Double(quantityKG),
              let cost = Double(unitCostJPY),
              let fresh = Int(freshnessDays),
              let moist = Double(moisturePercent),
              let reorder = Double(reorderThresholdKG),
              let shelf = Int(shelfLifeDays)
        else {
            showAlert = true
            return
        }

        let newEntry = IngredientEntry(
            id: entryToEdit?.id ?? UUID(),
            ingredientName: ingredientName,
            category: category,
            supplierName: supplierName,
            supplierRegion: supplierRegion,
            purchaseDate: purchaseDate,
            quantityKG: qty,
            unitCostJPY: cost,
            freshnessDays: fresh,
            storageCondition: storageCondition,
            allergenInfo: allergenInfo,
            sustainabilityLevel: sustainabilityLevel,
            originPrefecture: originPrefecture,
            moisturePercent: moist,
            batchLinked: batchLinked,
            reorderThresholdKG: reorder,
            lastChecked: lastChecked,
            qualityGrade: qualityGrade,
            comments: comments,
            shelfLifeDays: shelf
        )

        if entryToEdit != nil {
            manager.update(newEntry)
        } else {
            manager.add(newEntry)
        }

        presentationMode.wrappedValue.dismiss()
    }
}
