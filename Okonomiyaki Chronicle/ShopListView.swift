import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct ShopListView: View {
    @ObservedObject var manager: ShopProfileManager
    @State private var selectedEntry: ShopProfileEntry? = nil
    @State private var showingAddEdit = false

    var body: some View {
        NavigationView {
            ZStack {
                // Soft blue gradient background
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex: "E0F7FA"), Color.white]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                if manager.shops.isEmpty {
                    VStack(spacing: 10) {
                        Image(systemName: "building.2.crop.circle")
                            .font(.system(size: 70))
                            .foregroundColor(Color(hex: "0284C7").opacity(0.8))
                        Text("No Shops Yet")
                            .font(.title3.weight(.semibold))
                            .foregroundColor(.gray)
                        Text("Tap + to record your first Okonomiyaki shop profile.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.gray.opacity(0.7))
                            .padding(.horizontal, 32)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(manager.shops) { entry in
                                ShopCardView(entry: entry)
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
                                    .animation(.spring(), value: manager.shops)
                            }
                            .padding(.horizontal)
                        }
                        .padding(.vertical, 10)
                    }
                }
            }
            .navigationTitle("Shops")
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
                    .accessibilityLabel("Add Shop")
                }
            }
            .sheet(isPresented: $showingAddEdit) {
                ShopAddEditView(manager: manager, entryToEdit: $selectedEntry)
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
// MARK: - Shop Card View
struct ShopCardView: View {
    let entry: ShopProfileEntry

    var body: some View {
        ZStack(alignment: .topLeading) {
            // Frosted-glass background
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
                    Text(entry.shopName)
                        .font(.headline)
                        .foregroundColor(Color(hex: "0F172A"))
                        .lineLimit(1)
                    Spacer()
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text("\(entry.ratingOutOf10, specifier: "%.1f")")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(Color(hex: "0C4A6E"))
                    }
                }

                // Location + Chef
                HStack(spacing: 6) {
                    Label("\(entry.regionCity), \(entry.locationPrefecture)", systemImage: "mappin.and.ellipse")
                    Spacer()
                    Label(entry.shopType, systemImage: "building.2")
                }
                .font(.caption)
                .foregroundColor(Color(hex: "334155"))

                Divider().padding(.vertical, 4)

                // Chef and cuisine type
                HStack {
                    Label(entry.chefName, systemImage: "person.fill")
                    Spacer()
                    Text(entry.specialization)
                        .font(.caption)
                        .foregroundColor(Color(hex: "0284C7"))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color(hex: "E0F2FE"))
                        .cornerRadius(6)
                }
                .font(.caption)
                .foregroundColor(Color(hex: "334155"))

                // Stats row
                HStack {
                    Label("¥\(entry.averagePriceJPY, specifier: "%.0f") avg", systemImage: "yensign.circle")
                    Spacer()
                    Label("\(entry.customerFootfallPerDay)/day", systemImage: "figure.walk")
                }
                .font(.caption2)
                .foregroundColor(.secondary)
            }
            .padding(14)
        }
        .frame(maxWidth: .infinity, minHeight: 120)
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
