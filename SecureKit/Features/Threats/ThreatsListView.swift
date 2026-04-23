import SwiftUI

struct ThreatsListView: View {
    @State private var searchText = ""
    @State private var selectedCategory: ThreatCategory = .all
    @State private var selectedThreat: CyberThreat?

    private var filteredThreats: [CyberThreat] {
        cyberThreats.filter { threat in
            let matchesCategory = selectedCategory == .all || threat.category == selectedCategory
            let matchesSearch = searchText.isEmpty ||
                threat.title.localizedCaseInsensitiveContains(searchText) ||
                threat.subtitle.localizedCaseInsensitiveContains(searchText) ||
                threat.overview.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesSearch
        }
    }

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            VStack(spacing: 0) {
                header
                searchBar
                categoryFilter
                threatsList
            }
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Cyber Threats")
                    .font(.heading2)
                    .foregroundColor(Color("textPrimary"))

                Text("\(cyberThreats.count) threats documented")
                    .font(.caption)
                    .foregroundColor(Color("textTertiary"))
            }
            Spacer()

            ZStack {
                Circle()
                    .fill(Color("breached").opacity(0.15))
                    .frame(width: 42, height: 42)

                Image(systemName: "exclamationmark.shield.fill")
                    .font(.system(size: 20))
                    .foregroundColor(Color("breached"))
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 8)
    }

    // MARK: - Search

    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 15))
                .foregroundColor(Color("textTertiary"))

            TextField("Search threats...", text: $searchText)
                .font(.bodyRegular)
                .foregroundColor(Color("textPrimary"))
                .autocorrectionDisabled()

            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 15))
                        .foregroundColor(Color("textTertiary"))
                }
            }
        }
        .padding(12)
        .background(Color("bgTertiary"))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
    }

    // MARK: - Category Filter

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(ThreatCategory.allCases, id: \.rawValue) { category in
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            selectedCategory = category
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: category.icon)
                                .font(.system(size: 11))

                            Text(category.rawValue)
                                .font(.system(size: 12, weight: .semibold))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(
                            selectedCategory == category
                                ? category.color.opacity(0.2)
                                : Color("bgTertiary")
                        )
                        .foregroundColor(
                            selectedCategory == category
                                ? category.color
                                : Color("textSecondary")
                        )
                        .clipShape(Capsule())
                        .overlay(
                            Capsule()
                                .stroke(
                                    selectedCategory == category
                                        ? category.color.opacity(0.4)
                                        : Color.clear,
                                    lineWidth: 1
                                )
                        )
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 12)
    }

    // MARK: - Threats List

    private var threatsList: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: 12) {
                ForEach(filteredThreats) { threat in
                    Button {
                        selectedThreat = threat
                    } label: {
                        threatCard(threat)
                    }
                    .buttonStyle(.plain)
                }

                if filteredThreats.isEmpty {
                    emptyState
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 120)
        }
        .scrollContentBackground(.hidden)
        .fullScreenCover(item: $selectedThreat) { threat in
            ThreatDetailView(threat: threat)
        }
    }

    private func threatCard(_ threat: CyberThreat) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(threat.category.color.opacity(0.12))
                    .frame(width: 48, height: 48)

                Image(systemName: threat.icon)
                    .font(.system(size: 20))
                    .foregroundColor(threat.category.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(threat.title)
                    .font(.bodyMedium)
                    .foregroundColor(Color("textPrimary"))
                    .lineLimit(1)

                Text(threat.subtitle)
                    .font(.caption)
                    .foregroundColor(Color("textSecondary"))
                    .lineLimit(1)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                severityBadge(threat.severity)

                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(Color("textTertiary"))
            }
        }
        .padding(14)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 2)
                .fill(threat.severity.color)
                .frame(width: 3)
                .padding(.vertical, 10)
        }
    }

    private func severityBadge(_ severity: ThreatSeverity) -> some View {
        Text(severity.rawValue)
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(severity.color)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(severity.color.opacity(0.15))
            .clipShape(Capsule())
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 36))
                .foregroundColor(Color("textTertiary"))
            Text("No threats found")
                .font(.bodyMedium)
                .foregroundColor(Color("textSecondary"))
            Text("Try a different search or category")
                .font(.caption)
                .foregroundColor(Color("textTertiary"))
        }
        .padding(.top, 60)
    }
}
