import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct RecipeAddEditView: View {
    @ObservedObject var manager: RecipeManager
    @Binding var entryToEdit: RecipeEntry?
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - Fields
    @State private var recipeName = ""
    @State private var styleType = "Osaka"
    @State private var baseFlourRatioG = ""
    @State private var yamContentG = ""
    @State private var dashiVolumeML = ""
    @State private var eggCount = ""
    @State private var cabbageWeightG = ""
    @State private var proteinType = "Pork Belly"
    @State private var toppingCombo = ""
    @State private var sauceType = "Traditional Osaka Sauce"
    @State private var oilUsed = "Vegetable Oil"
    @State private var flipCount = ""
    @State private var cookTempC = ""
    @State private var cookDurationMin = ""
    @State private var textureScore = ""
    @State private var tasteRating = ""
    @State private var servingSize = ""
    @State private var experimentNotes = ""
    @State private var equipmentUsed = ""
    
    @State private var showAlert = false
    
    // MARK: - Picker Options
    private let styleOptions = ["Osaka", "Hiroshima", "Tokyo", "Fusion"]
    private let proteinOptions = ["Pork Belly", "Shrimp", "Squid", "Mixed Seafood"]
    private let sauceOptions = ["Traditional Osaka Sauce", "Sweet Hiroshima Sauce", "Spicy Tokyo Sauce", "Miso Base"]
    private let oilOptions = ["Vegetable Oil", "Canola Oil", "Sesame Oil", "Olive Oil"]
    
    // MARK: - Body
    var body: some View {
        NavigationView {
            Form {
                // MARK: - Recipe Info
                Section(header: Text("Recipe Info")) {
                    TextField("Recipe Name", text: $recipeName)
                    
                    Picker("Style Type", selection: $styleType) {
                        ForEach(styleOptions, id: \.self) { Text($0) }
                    }
                    
                    Picker("Protein Type", selection: $proteinType) {
                        ForEach(proteinOptions, id: \.self) { Text($0) }
                    }
                    
                    Picker("Sauce Type", selection: $sauceType) {
                        ForEach(sauceOptions, id: \.self) { Text($0) }
                    }
                    
                    Picker("Oil Used", selection: $oilUsed) {
                        ForEach(oilOptions, id: \.self) { Text($0) }
                    }
                }
                
                // MARK: - Cooking Metrics
                Section(header: Text("Cooking Metrics")) {
                    TextField("Base Flour (g)", text: $baseFlourRatioG)
                        .keyboardType(.decimalPad)
                    
                    TextField("Yam Content (g)", text: $yamContentG)
                        .keyboardType(.decimalPad)
                    
                    TextField("Dashi Volume (ml)", text: $dashiVolumeML)
                        .keyboardType(.decimalPad)
                    
                    TextField("Egg Count", text: $eggCount)
                        .keyboardType(.numberPad)
                    
                    TextField("Cabbage Weight (g)", text: $cabbageWeightG)
                        .keyboardType(.decimalPad)
                    
                    TextField("Flip Count", text: $flipCount)
                        .keyboardType(.numberPad)
                    
                    TextField("Cook Temp (°C)", text: $cookTempC)
                        .keyboardType(.decimalPad)
                    
                    TextField("Cook Duration (min)", text: $cookDurationMin)
                        .keyboardType(.numberPad)
                }
                
                // MARK: - Results & Notes
                Section(header: Text("Results & Notes")) {
                    TextField("Texture Score (1–10)", text: $textureScore)
                        .keyboardType(.numberPad)
                    
                    TextField("Taste Rating (0–10)", text: $tasteRating)
                        .keyboardType(.decimalPad)
                    
                    TextField("Serving Size", text: $servingSize)
                        .keyboardType(.numberPad)
                    
                    TextField("Topping Combo", text: $toppingCombo)
                    TextField("Experiment Notes", text: $experimentNotes)
                    TextField("Equipment Used", text: $equipmentUsed)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Recipe" : "Edit Recipe")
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
                Alert(
                    title: Text("Missing Information"),
                    message: Text("Please fill all required fields before saving."),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
    
    // MARK: - Populate Fields
    private func populateFields() {
        guard let e = entryToEdit else { return }
        recipeName = e.recipeName
        styleType = e.styleType
        baseFlourRatioG = String(e.baseFlourRatioG)
        yamContentG = String(e.yamContentG)
        dashiVolumeML = String(e.dashiVolumeML)
        eggCount = String(e.eggCount)
        cabbageWeightG = String(e.cabbageWeightG)
        proteinType = e.proteinType
        toppingCombo = e.toppingCombo
        sauceType = e.sauceType
        oilUsed = e.oilUsed
        flipCount = String(e.flipCount)
        cookTempC = String(e.cookTempC)
        cookDurationMin = String(e.cookDurationMin)
        textureScore = String(e.textureScore)
        tasteRating = String(e.tasteRating)
        servingSize = String(e.servingSize)
        experimentNotes = e.experimentNotes
        equipmentUsed = e.equipmentUsed
    }
    
    // MARK: - Save Entry
    private func saveEntry() {
        guard !recipeName.isEmpty,
              let flour = Double(baseFlourRatioG),
              let yam = Double(yamContentG),
              let dashi = Double(dashiVolumeML),
              let eggs = Int(eggCount),
              let cabbage = Double(cabbageWeightG),
              let flips = Int(flipCount),
              let temp = Double(cookTempC),
              let duration = Int(cookDurationMin),
              let texture = Int(textureScore),
              let taste = Double(tasteRating),
              let serving = Int(servingSize)
        else {
            showAlert = true
            return
        }
        
        let newEntry = RecipeEntry(
            id: entryToEdit?.id ?? UUID(),
            recipeName: recipeName,
            styleType: styleType,
            baseFlourRatioG: flour,
            yamContentG: yam,
            dashiVolumeML: dashi,
            eggCount: eggs,
            cabbageWeightG: cabbage,
            proteinType: proteinType,
            toppingCombo: toppingCombo,
            sauceType: sauceType,
            oilUsed: oilUsed,
            flipCount: flips,
            cookTempC: temp,
            cookDurationMin: duration,
            textureScore: texture,
            tasteRating: taste,
            servingSize: serving,
            experimentNotes: experimentNotes,
            equipmentUsed: equipmentUsed,
            batchDate: Date(),
            createdAt: entryToEdit?.createdAt ?? Date()
        )
        
        if entryToEdit != nil {
            manager.update(newEntry)
        } else {
            manager.add(newEntry)
        }
        
        presentationMode.wrappedValue.dismiss()
    }
}
