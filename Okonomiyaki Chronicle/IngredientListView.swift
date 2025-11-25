import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct IngredientListView: View {
    @ObservedObject var manager: IngredientManager
    @State private var selectedEntry: IngredientEntry? = nil
    @State private var showingAddEdit = false

    var body: some View {
        NavigationView {
            ZStack {
                // Matching aqua gradient background
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex: "E0F7FA"), Color.white]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                if manager.ingredients.isEmpty {
                    VStack(spacing: 10) {
                        Image(systemName: "leaf.circle.fill")
                            .font(.system(size: 70))
                            .foregroundColor(Color(hex: "0284C7").opacity(0.8))
                        Text("No Ingredients Yet")
                            .font(.title3.weight(.semibold))
                            .foregroundColor(.gray)
                        Text("Tap + to add your first inventory record.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.gray.opacity(0.7))
                            .padding(.horizontal, 32)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(manager.ingredients) { entry in
                                IngredientCard(entry: entry)
                                    .onTapGesture {
                                        selectedEntry = entry
                                        showingAddEdit = true
                                    }
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            withAnimation { manager.delete(entry) }
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                                    .transition(.scale)
                                    .animation(.spring(), value: manager.ingredients)
                            }
                            .padding(.horizontal)
                        }
                        .padding(.vertical, 10)
                    }
                }
            }
            .navigationTitle("Ingredients")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        selectedEntry = nil
                        showingAddEdit = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(Color(hex: "0284C7"), Color(hex: "7DD3FC"))
                            .font(.system(size: 26, weight: .bold))
                    }
                    .accessibilityLabel("Add Ingredient")
                }
            }
            .sheet(isPresented: $showingAddEdit) {
                IngredientAddEditView(manager: manager, entryToEdit: $selectedEntry)
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct IngredientCard: View {
    let entry: IngredientEntry

    var body: some View {
        ZStack(alignment: .topLeading) {
            // Frosted glass background
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white.opacity(0.15))
                .background(
                    LinearGradient(
                        colors: [Color(hex: "0284C7").opacity(0.25),
                                 Color(hex: "67E8F9").opacity(0.15)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .background(.ultraThinMaterial)
                .cornerRadius(18)
                .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 4)

            VStack(alignment: .leading, spacing: 10) {
                // Header
                HStack {
                    Text(entry.ingredientName)
                        .font(.headline)
                        .foregroundColor(Color(hex: "0F172A"))
                        .lineLimit(1)
                    Spacer()
                    Text(entry.category)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color(hex: "0EA5E9").opacity(0.15))
                        .cornerRadius(6)
                        .foregroundColor(Color(hex: "0C4A6E"))
                }

                // Key data row
                HStack(spacing: 8) {
                    Label(entry.supplierRegion, systemImage: "mappin.and.ellipse")
                    Label("\(entry.quantityKG, specifier: "%.1f") kg", systemImage: "cube.box.fill")
                    Label("¥\(entry.unitCostJPY, specifier: "%.0f")/kg", systemImage: "yensign.circle")
                }
                .font(.caption)
                .foregroundColor(Color(hex: "334155"))

                Divider().padding(.vertical, 4)

                // Status row
                HStack {
                    Text("Fresh \(entry.freshnessDays) days")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(entry.sustainabilityLevel)
                        .font(.caption)
                        .foregroundColor(Color(hex: "0284C7"))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color(hex: "E0F2FE"))
                        .cornerRadius(6)
                }
            }
            .padding(14)
        }
        .frame(maxWidth: .infinity, minHeight: 110)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        colors: [Color.white.opacity(0.7),
                                 Color(hex: "E0F2FE").opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color(hex: "BAE6FD").opacity(0.6), lineWidth: 1)
        )
    }
}
