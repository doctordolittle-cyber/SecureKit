import SwiftUI

struct SecurityView: View {
    @ObservedObject var securityVM: SecurityViewModel
    @ObservedObject var vaultVM: VaultViewModel

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    header
                    scoreCard
                    breakdownGrid
                    auditButton
                    issuesList
                }
                .padding(20)
                .padding(.bottom, 100)
            }
            .scrollContentBackground(.hidden)
        }
    }

    private var header: some View {
        HStack {
            Text("Security")
                .font(.heading2)
                .foregroundColor(Color("textPrimary"))
            Spacer()
        }
        .padding(.top, 8)
    }

    private var scoreCard: some View {
        CyberCard(accentColor: Color("accentBlue"), hasGlow: true) {
            VStack(spacing: 16) {
                GlowingRing(
                    progress: Double(securityVM.auditResult.score) / 100.0,
                    score: securityVM.auditResult.score,
                    color: scoreColor
                )
                .frame(height: 200)

                Text("Security Score")
                    .font(.heading3)
                    .foregroundColor(Color("textSecondary"))

                if securityVM.scoreTrend != 0 {
                    HStack(spacing: 4) {
                        Image(systemName: securityVM.scoreTrend > 0 ? "arrow.up.right" : "arrow.down.right")
                        Text("\(abs(securityVM.scoreTrend)) points")
                    }
                    .font(.captionMedium)
                    .foregroundColor(securityVM.scoreTrend > 0 ? Color("matrixGreen") : Color("breached"))
                }
            }
        }
    }

    private var scoreColor: Color {
        let score = securityVM.auditResult.score
        if score >= 70 { return Color("matrixGreen") }
        if score >= 40 { return Color("mediumPassword") }
        return Color("breached")
    }

    private var breakdownGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            miniCard(title: "Weak", count: securityVM.weakCount, subtitle: "Need attention", color: Color("weakPassword"))
            miniCard(title: "Reused", count: securityVM.reusedCount, subtitle: "Duplicates found", color: Color("mediumPassword"))
            miniCard(title: "Breached", count: securityVM.breachedCount, subtitle: "Compromised", color: Color("breached"))
            miniCard(title: "Strong", count: securityVM.strongCount, subtitle: "Secure", color: Color("matrixGreen"))
        }
    }

    private func miniCard(title: String, count: Int, subtitle: String, color: Color) -> some View {
        VStack(spacing: 8) {
            Text("\(count)")
                .font(.heading2)
                .foregroundColor(color)

            Text(title)
                .font(.bodySemiBold)
                .foregroundColor(Color("textPrimary"))

            Text(subtitle)
                .font(.smallLabel)
                .foregroundColor(Color("textTertiary"))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color("dividerBorder"), lineWidth: 0.5)
        )
    }

    private var auditButton: some View {
        CyberButton(
            securityVM.isAuditing ? "Scanning..." : "Run Security Audit",
            icon: securityVM.isAuditing ? "hourglass" : "shield.checkered"
        ) {
            securityVM.runAudit(entries: vaultVM.entries)
        }
        .disabled(securityVM.isAuditing)
        .opacity(securityVM.isAuditing ? 0.7 : 1)
    }

    private var issuesList: some View {
        VStack(alignment: .leading, spacing: 12) {
            if !securityVM.issues.isEmpty {
                Text("Issues Found")
                    .font(.heading3)
                    .foregroundColor(Color("textPrimary"))

                ForEach(securityVM.issues) { issue in
                    issueCard(issue)
                }
            }
        }
    }

    private func issueCard(_ issue: SecurityIssue) -> some View {
        CyberCard(accentColor: Color(issue.severity.colorName), hasLeftBorder: true) {
            HStack(spacing: 14) {
                Image(systemName: issue.severity.iconName)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(Color(issue.severity.colorName))
                    .frame(width: 40)

                VStack(alignment: .leading, spacing: 4) {
                    Text(issue.title)
                        .font(.bodySemiBold)
                        .foregroundColor(Color("textPrimary"))
                        .lineLimit(2)

                    Text(issue.description)
                        .font(.captionRegular)
                        .foregroundColor(Color("textSecondary"))
                        .lineLimit(3)
                }

                Spacer()
            }
        }
    }
}
