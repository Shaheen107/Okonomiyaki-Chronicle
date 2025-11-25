import SwiftUI
@available(iOS 14.0, *)
@available(iOS 15.0, *)
struct ReportListView: View {
    @ObservedObject var manager: ReportManager
    @State private var selectedEntry: ReportEntry? = nil
    @State private var showingAddEdit = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient to match all tabs
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex: "E0F7FA"), Color.white]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                if manager.reports.isEmpty {
                    VStack(spacing: 10) {
                        Image(systemName: "chart.bar.doc.horizontal.fill")
                            .font(.system(size: 70))
                            .foregroundColor(Color(hex: "0284C7").opacity(0.8))
                        Text("No Reports Yet")
                            .font(.title3.weight(.semibold))
                            .foregroundColor(.gray)
                        Text("Tap + to log your first Okonomiyaki performance report.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.gray.opacity(0.7))
                            .padding(.horizontal, 32)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(manager.reports) { entry in
                                ReportCardView(entry: entry)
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
                                    .animation(.spring(), value: manager.reports)
                            }
                            .padding(.horizontal)
                        }
                        .padding(.vertical, 10)
                    }
                }
            }
            .navigationTitle("Reports")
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
                    .accessibilityLabel("Add Report")
                }
            }
            .sheet(isPresented: $showingAddEdit) {
                ReportAddEditView(manager: manager, entryToEdit: $selectedEntry)
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
// MARK: - Report Card View
struct ReportCardView: View {
    let entry: ReportEntry

    var body: some View {
        ZStack(alignment: .topLeading) {
            // Frosted glass base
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
                // Header — Report title & period
                HStack {
                    Text(entry.reportTitle)
                        .font(.headline)
                        .foregroundColor(Color(hex: "0F172A"))
                        .lineLimit(1)
                    Spacer()
                    Text(entry.recordedBy)
                        .font(.caption)
                        .foregroundColor(Color(hex: "0C4A6E"))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color(hex: "E0F2FE"))
                        .cornerRadius(6)
                }
                
                Text("📅 \(entry.periodStart, style: .date) – \(entry.periodEnd, style: .date)")
                    .font(.caption)
                    .foregroundColor(Color(hex: "475569"))

                Divider().padding(.vertical, 4)
                
                // Key stats row
                HStack(spacing: 12) {
                    Label("Batches \(entry.totalBatches)", systemImage: "tray.full.fill")
                    Label("Taste \(entry.averageTasteScore, specifier: "%.1f")★", systemImage: "star.fill")
                    Label("Profit ¥\(entry.totalProfitJPY, specifier: "%.0f")", systemImage: "yensign.circle")
                }
                .font(.caption)
                .foregroundColor(Color(hex: "334155"))
                
                // Mid summary
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Label("Top Style: \(entry.bestSellingStyle)", systemImage: "flame.fill")
                        Spacer()
                        Label("Top Ingredient: \(entry.topIngredientUsed)", systemImage: "leaf.fill")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }

                Divider().padding(.vertical, 4)

                // Footer — Revenue, sustainability, etc.
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Revenue ¥\(entry.totalRevenueJPY, specifier: "%.0f")")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(Color(hex: "0284C7"))
                        Text("Sustainability: \(entry.sustainabilityScore, specifier: "%.1f")")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 2) {
                        Text("Trend:")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        Text(entry.experimentCorrelationFound ? "Positive Correlation" : "No Correlation")
                            .font(.caption.weight(.medium))
                            .foregroundColor(entry.experimentCorrelationFound ? .green : .gray)
                    }
                }
            }
            .padding(14)
        }
        .frame(maxWidth: .infinity, minHeight: 130)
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
