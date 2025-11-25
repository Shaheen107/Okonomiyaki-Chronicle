

import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct ReportAddEditView: View {
    @ObservedObject var manager: ReportManager
    @Binding var entryToEdit: ReportEntry?
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - Fields
    @State private var reportTitle = ""
    @State private var periodStart = Date()
    @State private var periodEnd = Date()
    @State private var totalBatches = ""
    @State private var averageTasteScore = ""
    @State private var averageCookTime = ""
    @State private var totalIngredientCost = ""
    @State private var averageCostPerPlate = ""
    @State private var bestSellingStyle = "Osaka"
    @State private var topIngredientUsed = ""
    @State private var sustainabilityScore = ""
    @State private var totalRevenue = ""
    @State private var totalProfit = ""
    @State private var flavorTrendNotes = ""
    @State private var feedbackHighlights = ""
    @State private var improvementSuggestions = ""
    @State private var experimentCorrelationFound = false
    @State private var topPerformerRecipe = ""
    @State private var recordedBy = ""
    
    @State private var showAlert = false
    
    // MARK: - Dropdown options
    private let styles = ["Osaka", "Hiroshima", "Tokyo", "Fusion"]
    private let topIngredients = ["Cabbage", "Pork", "Shrimp", "Noodles"]
    private let correlationOptions = ["Found", "Not Found"]
    private let recorders = ["Chef Kenta", "Analyst Ayumi", "Team Report"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("General Info")) {
                    TextField("Report Title", text: $reportTitle)
                    DatePicker("Start Date", selection: $periodStart, displayedComponents: .date)
                    DatePicker("End Date", selection: $periodEnd, displayedComponents: .date)
                    Picker("Best Selling Style", selection: $bestSellingStyle) {
                        ForEach(styles, id: \.self) { Text($0) }
                    }
                    Picker("Top Ingredient", selection: $topIngredientUsed) {
                        ForEach(topIngredients, id: \.self) { Text($0) }
                    }
                }
                
                Section(header: Text("Statistics")) {
                    TextField("Total Batches", text: $totalBatches).keyboardType(.numberPad)
                    TextField("Avg Taste Score", text: $averageTasteScore).keyboardType(.decimalPad)
                    TextField("Avg Cook Time (min)", text: $averageCookTime).keyboardType(.decimalPad)
                    TextField("Total Ingredient Cost (JPY)", text: $totalIngredientCost).keyboardType(.decimalPad)
                    TextField("Avg Cost/Plate (JPY)", text: $averageCostPerPlate).keyboardType(.decimalPad)
                    TextField("Sustainability Score", text: $sustainabilityScore).keyboardType(.decimalPad)
                    TextField("Total Revenue (JPY)", text: $totalRevenue).keyboardType(.decimalPad)
                    TextField("Total Profit (JPY)", text: $totalProfit).keyboardType(.decimalPad)
                }
                
                Section(header: Text("Feedback & Insights")) {
                    TextField("Flavor Trend Notes", text: $flavorTrendNotes)
                    TextField("Customer Highlights", text: $feedbackHighlights)
                    TextField("Improvement Suggestions", text: $improvementSuggestions)
                    Picker("Experiment Correlation", selection: $experimentCorrelationFound) {
                        Text("Found").tag(true)
                        Text("Not Found").tag(false)
                    }
                    TextField("Top Performer Recipe", text: $topPerformerRecipe)
                    Picker("Recorded By", selection: $recordedBy) {
                        ForEach(recorders, id: \.self) { Text($0) }
                    }
                }
            }
            .navigationTitle(entryToEdit == nil ? "New Report" : "Edit Report")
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
                Alert(title: Text("Missing Info"), message: Text("Please complete required fields."), dismissButton: .default(Text("OK")))
            }
        }
    }
    
    // MARK: - Populate
    private func populateFields() {
        guard let e = entryToEdit else { return }
        reportTitle = e.reportTitle
        periodStart = e.periodStart
        periodEnd = e.periodEnd
        totalBatches = "\(e.totalBatches)"
        averageTasteScore = "\(e.averageTasteScore)"
        averageCookTime = "\(e.averageCookTimeMin)"
        totalIngredientCost = "\(e.totalIngredientCostJPY)"
        averageCostPerPlate = "\(e.averageCostPerPlateJPY)"
        bestSellingStyle = e.bestSellingStyle
        topIngredientUsed = e.topIngredientUsed
        sustainabilityScore = "\(e.sustainabilityScore)"
        totalRevenue = "\(e.totalRevenueJPY)"
        totalProfit = "\(e.totalProfitJPY)"
        flavorTrendNotes = e.flavorTrendNotes
        feedbackHighlights = e.customerFeedbackHighlights
        improvementSuggestions = e.improvementSuggestions
        experimentCorrelationFound = e.experimentCorrelationFound
        topPerformerRecipe = e.topPerformerRecipe
        recordedBy = e.recordedBy
    }
    
    // MARK: - Save
    private func saveEntry() {
        guard !reportTitle.isEmpty,
              let batches = Int(totalBatches),
              let taste = Double(averageTasteScore),
              let cook = Double(averageCookTime),
              let ingredientCost = Double(totalIngredientCost),
              let avgPlate = Double(averageCostPerPlate),
              let sustain = Double(sustainabilityScore),
              let revenue = Double(totalRevenue),
              let profit = Double(totalProfit)
        else {
            showAlert = true
            return
        }
        
        let newEntry = ReportEntry(
            id: entryToEdit?.id ?? UUID(),
            reportTitle: reportTitle,
            periodStart: periodStart,
            periodEnd: periodEnd,
            totalBatches: batches,
            averageTasteScore: taste,
            averageCookTimeMin: cook,
            totalIngredientCostJPY: ingredientCost,
            averageCostPerPlateJPY: avgPlate,
            bestSellingStyle: bestSellingStyle,
            topIngredientUsed: topIngredientUsed,
            sustainabilityScore: sustain,
            totalRevenueJPY: revenue,
            totalProfitJPY: profit,
            flavorTrendNotes: flavorTrendNotes,
            customerFeedbackHighlights: feedbackHighlights,
            improvementSuggestions: improvementSuggestions,
            experimentCorrelationFound: experimentCorrelationFound,
            topPerformerRecipe: topPerformerRecipe,
            recordedBy: recordedBy,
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
