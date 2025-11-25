
import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct ShopAddEditView: View {
    @ObservedObject var manager: ShopProfileManager
    @Binding var entryToEdit: ShopProfileEntry?
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - Fields
    @State private var shopName = ""
    @State private var chefName = ""
    @State private var locationPrefecture = ""
    @State private var regionCity = ""
    @State private var shopType = "Restaurant"
    @State private var specialization = ""
    @State private var style = "Osaka"
    @State private var yearsInOperation = ""
    @State private var customerFootfallPerDay = ""
    @State private var averagePriceJPY = ""
    @State private var griddleType = "Cast Iron Teppan"
    @State private var oilType = "Vegetable Oil"
    @State private var flippingTechnique = ""
    @State private var platingStyle = ""
    @State private var specialtySauce = ""
    @State private var signatureDish = ""
    @State private var heritageStory = ""
    @State private var ratingOutOf10 = ""
    @State private var lastVisited = Date()
    @State private var notes = ""
    
    @State private var showAlert = false

    // MARK: - Dropdown options
    private let shopTypes = ["Street Stall", "Restaurant", "Family-run", "Modern Cafe"]
    private let styles = ["Osaka", "Hiroshima", "Tokyo", "Fusion"]
    private let oilOptions = ["Vegetable Oil", "Canola Oil", "Sesame Oil", "Olive Oil"]
    private let griddleOptions = ["Cast Iron Teppan", "Steel Griddle", "Copper Surface", "Hybrid Plate"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Shop Details")) {
                    TextField("Shop Name", text: $shopName)
                    TextField("Chef Name", text: $chefName)
                    TextField("Prefecture", text: $locationPrefecture)
                    TextField("City/Region", text: $regionCity)
                    Picker("Shop Type", selection: $shopType) {
                        ForEach(shopTypes, id: \.self) { Text($0) }
                    }
                    TextField("Specialization", text: $specialization)
                    Picker("Style", selection: $style) {
                        ForEach(styles, id: \.self) { Text($0) }
                    }
                }

                Section(header: Text("Performance")) {
                    TextField("Years in Operation", text: $yearsInOperation)
                        .keyboardType(.numberPad)
                    TextField("Customer Footfall / Day", text: $customerFootfallPerDay)
                        .keyboardType(.numberPad)
                    TextField("Average Price (JPY)", text: $averagePriceJPY)
                        .keyboardType(.decimalPad)
                    TextField("Rating (out of 10)", text: $ratingOutOf10)
                        .keyboardType(.decimalPad)
                }

                Section(header: Text("Cooking Style")) {
                    Picker("Griddle Type", selection: $griddleType) {
                        ForEach(griddleOptions, id: \.self) { Text($0) }
                    }
                    Picker("Oil Type", selection: $oilType) {
                        ForEach(oilOptions, id: \.self) { Text($0) }
                    }
                    TextField("Flipping Technique", text: $flippingTechnique)
                    TextField("Plating Style", text: $platingStyle)
                    TextField("Specialty Sauce", text: $specialtySauce)
                    TextField("Signature Dish", text: $signatureDish)
                }

                Section(header: Text("Story & Notes")) {
                    TextField("Heritage Story", text: $heritageStory)
                    DatePicker("Last Visited", selection: $lastVisited, displayedComponents: .date)
                    TextField("Notes", text: $notes)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Shop" : "Edit Shop")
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
                Alert(title: Text("Missing Info"),
                      message: Text("Please fill all required fields."),
                      dismissButton: .default(Text("OK")))
            }
        }
    }

    // MARK: - Populate data if editing
    private func populateFields() {
        guard let e = entryToEdit else { return }
        shopName = e.shopName
        chefName = e.chefName
        locationPrefecture = e.locationPrefecture
        regionCity = e.regionCity
        shopType = e.shopType
        specialization = e.specialization
        style = e.style
        yearsInOperation = "\(e.yearsInOperation)"
        customerFootfallPerDay = "\(e.customerFootfallPerDay)"
        averagePriceJPY = "\(e.averagePriceJPY)"
        griddleType = e.griddleType
        oilType = e.oilType
        flippingTechnique = e.flippingTechnique
        platingStyle = e.platingStyle
        specialtySauce = e.specialtySauce
        signatureDish = e.signatureDish
        heritageStory = e.heritageStory
        ratingOutOf10 = "\(e.ratingOutOf10)"
        lastVisited = e.lastVisited
        notes = e.notes
    }

    // MARK: - Save Entry
    private func saveEntry() {
        guard !shopName.isEmpty,
              let years = Int(yearsInOperation),
              let footfall = Int(customerFootfallPerDay),
              let price = Double(averagePriceJPY),
              let rating = Double(ratingOutOf10)
        else {
            showAlert = true
            return
        }

        let newEntry = ShopProfileEntry(
            id: entryToEdit?.id ?? UUID(),
            shopName: shopName,
            chefName: chefName,
            locationPrefecture: locationPrefecture,
            regionCity: regionCity,
            shopType: shopType,
            specialization: specialization,
            style: style,
            yearsInOperation: years,
            customerFootfallPerDay: footfall,
            averagePriceJPY: price,
            griddleType: griddleType,
            oilType: oilType,
            flippingTechnique: flippingTechnique,
            platingStyle: platingStyle,
            specialtySauce: specialtySauce,
            signatureDish: signatureDish,
            heritageStory: heritageStory,
            ratingOutOf10: rating,
            lastVisited: lastVisited,
            notes: notes
        )

        if entryToEdit != nil {
            manager.update(newEntry)
        } else {
            manager.add(newEntry)
        }
        presentationMode.wrappedValue.dismiss()
    }
}
