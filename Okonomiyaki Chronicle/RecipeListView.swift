import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct RecipeListView: View {
    @ObservedObject var manager: RecipeManager
    @State private var showAddEdit = false
    @State private var selectedEntry: RecipeEntry?

    var body: some View {
        NavigationView {
            ZStack {
                // Soft gradient background
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex: "E0F7FA"), Color.white]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                if manager.recipes.isEmpty {
                    VStack(spacing: 10) {
                        Image(systemName: "fork.knife.circle")
                            .font(.system(size: 70))
                            .foregroundColor(Color(hex: "0284C7").opacity(0.8))
                        Text("No Recipes Yet")
                            .font(.title3.weight(.semibold))
                            .foregroundColor(.gray)
                        Text("Tap + to record your first Okonomiyaki masterpiece.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.gray.opacity(0.7))
                            .padding(.horizontal, 32)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(manager.recipes) { entry in
                                RecipeCard(entry: entry)
                                    .onTapGesture {
                                        selectedEntry = entry
                                        showAddEdit = true
                                    }
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            withAnimation { manager.delete(entry) }
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                                    .transition(.scale)
                                    .animation(.spring(), value: manager.recipes)
                            }
                            .padding(.horizontal)
                        }
                        .padding(.vertical, 10)
                    }
                }
            }
            .navigationTitle("Okonomiyaki Recipes")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        selectedEntry = nil
                        showAddEdit = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(Color(hex: "0284C7"), Color(hex: "7DD3FC"))
                            .font(.system(size: 26, weight: .bold))
                    }
                    .accessibilityLabel("Add Recipe")
                }
            }
            .sheet(isPresented: $showAddEdit) {
                RecipeAddEditView(manager: manager, entryToEdit: $selectedEntry)
            }
        }
    }
}

@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct RecipeCard: View {
    let entry: RecipeEntry
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Glassy background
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
                // Header row
                HStack {
                    Text(entry.recipeName)
                        .font(.headline)
                        .foregroundColor(Color(hex: "0F172A"))
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Text(entry.styleType)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color(hex: "0EA5E9").opacity(0.15))
                        .cornerRadius(6)
                        .foregroundColor(Color(hex: "0C4A6E"))
                }
                
                // Key info
                HStack(spacing: 8) {
                    Label("\(entry.proteinType)", systemImage: "flame")
                    Label("\(entry.cookTempC, specifier: "%.0f")°C", systemImage: "thermometer")
                    Label("\(entry.cookDurationMin) min", systemImage: "clock")
                }
                .font(.caption)
                .foregroundColor(Color(hex: "334155"))
                
                Divider().padding(.vertical, 4)
                
                // Taste and texture row
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text("\(entry.tasteRating, specifier: "%.1f")")
                            .font(.subheadline.weight(.semibold))
                    }
                    
                    Spacer()
                    
                    Text("Texture \(entry.textureScore)/10")
                        .font(.caption)
                        .foregroundColor(.secondary)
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
