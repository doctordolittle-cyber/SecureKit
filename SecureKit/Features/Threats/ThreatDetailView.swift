import SwiftUI

struct ThreatDetailView: View {
    let threat: CyberThreat
    @Environment(\.dismiss) private var dismiss
    @State private var stepsRevealed: Set<Int> = []
    @State private var expandedStep: Int? = nil

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    headerSection
                    overviewSection
                    howItWorksSection
                    stepsSection
                    preventionSection
                    contactsSection
                    Spacer().frame(height: 40)
                }
            }
            .scrollContentBackground(.hidden)

            VStack {
                closeBar
                Spacer()
            }
        }
    }

    // MARK: - Close Bar

    private var closeBar: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 14, weight: .semibold))
                    Text("Back")
                        .font(.bodyMedium)
                }
                .foregroundColor(Color("accentBlue"))
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
            }
            Spacer()
        }
        .padding(.top, 8)
        .background(
            LinearGradient(
                colors: [Color("bgPrimary"), Color("bgPrimary").opacity(0)],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 80)
            .ignoresSafeArea()
        )
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(spacing: 16) {
            Spacer().frame(height: 56)

            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [threat.category.color.opacity(0.2), Color.clear],
                            center: .center,
                            startRadius: 10,
                            endRadius: 60
                        )
                    )
                    .frame(width: 120, height: 120)

                RoundedRectangle(cornerRadius: 24)
                    .fill(threat.category.color.opacity(0.12))
                    .frame(width: 72, height: 72)
                    .overlay(
                        Image(systemName: threat.icon)
                            .font(.system(size: 32))
                            .foregroundColor(threat.category.color)
                    )
            }

            VStack(spacing: 6) {
                Text(threat.title)
                    .font(.heading2)
                    .foregroundColor(Color("textPrimary"))
                    .multilineTextAlignment(.center)

                Text(threat.subtitle)
                    .font(.bodyRegular)
                    .foregroundColor(Color("textSecondary"))
                    .multilineTextAlignment(.center)
            }

            HStack(spacing: 12) {
                severityPill(threat.severity)
                categoryPill(threat.category)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
        .padding(.bottom, 24)
    }

    private func severityPill(_ severity: ThreatSeverity) -> some View {
        HStack(spacing: 5) {
            Circle()
                .fill(severity.color)
                .frame(width: 7, height: 7)
            Text(severity.rawValue)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(severity.color)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(severity.color.opacity(0.12))
        .clipShape(Capsule())
    }

    private func categoryPill(_ category: ThreatCategory) -> some View {
        HStack(spacing: 5) {
            Image(systemName: category.icon)
                .font(.system(size: 10))
            Text(category.rawValue)
                .font(.system(size: 12, weight: .semibold))
        }
        .foregroundColor(category.color)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(category.color.opacity(0.12))
        .clipShape(Capsule())
    }

    // MARK: - Overview

    private var overviewSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Overview", icon: "doc.text.fill")

            Text(threat.overview)
                .font(.bodyRegular)
                .foregroundColor(Color("textSecondary"))
                .lineSpacing(5)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
    }

    // MARK: - How It Works

    private var howItWorksSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("How It Works", icon: "gearshape.2.fill")

            Text(threat.howItWorks)
                .font(.bodyRegular)
                .foregroundColor(Color("textSecondary"))
                .lineSpacing(5)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 2)
                .fill(Color("mediumPassword"))
                .frame(width: 3)
                .padding(.vertical, 10)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
    }

    // MARK: - Steps

    private var stepsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                sectionTitle("What To Do", icon: "list.number")
                Spacer()
                Text("\(threat.steps.count) steps")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(Color("textTertiary"))
            }
            .padding(.horizontal, 20)

            VStack(spacing: 8) {
                ForEach(threat.steps) { step in
                    stepCard(step)
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 16)
    }

    private func stepCard(_ step: ThreatStep) -> some View {
        let isExpanded = expandedStep == step.number

        return Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                if isExpanded {
                    expandedStep = nil
                } else {
                    expandedStep = step.number
                    stepsRevealed.insert(step.number)
                }
            }
        } label: {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                stepsRevealed.contains(step.number)
                                    ? Color("matrixGreen").opacity(0.15)
                                    : Color("accentBlue").opacity(0.15)
                            )
                            .frame(width: 34, height: 34)

                        Text("\(step.number)")
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundColor(
                                stepsRevealed.contains(step.number)
                                    ? Color("matrixGreen")
                                    : Color("accentBlue")
                            )
                    }

                    Text(step.title)
                        .font(.bodyMedium)
                        .foregroundColor(Color("textPrimary"))
                        .multilineTextAlignment(.leading)

                    Spacer()

                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(Color("textTertiary"))
                }

                if isExpanded {
                    Text(step.description)
                        .font(.bodyRegular)
                        .foregroundColor(Color("textSecondary"))
                        .lineSpacing(4)
                        .padding(.top, 10)
                        .padding(.leading, 46)
                        .transition(.opacity.combined(with: .move(edge: .top)))
                }
            }
            .padding(14)
            .background(Color("bgSecondary"))
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(alignment: .leading) {
                RoundedRectangle(cornerRadius: 2)
                    .fill(
                        stepsRevealed.contains(step.number)
                            ? Color("matrixGreen")
                            : Color("accentBlue")
                    )
                    .frame(width: 3)
                    .padding(.vertical, 10)
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Prevention

    private var preventionSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Prevention Tips", icon: "shield.checkered")

            VStack(spacing: 8) {
                ForEach(Array(threat.preventionTips.enumerated()), id: \.offset) { _, tip in
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 14))
                            .foregroundColor(Color("matrixGreen"))
                            .padding(.top, 2)

                        Text(tip)
                            .font(.bodyRegular)
                            .foregroundColor(Color("textSecondary"))
                            .lineSpacing(3)
                    }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 2)
                .fill(Color("matrixGreen"))
                .frame(width: 3)
                .padding(.vertical, 10)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
    }

    // MARK: - Contacts

    private var contactsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("Where to Report", icon: "phone.arrow.up.right.fill")

            VStack(spacing: 8) {
                ForEach(threat.contacts) { contact in
                    HStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color("accentBlue").opacity(0.1))
                                .frame(width: 38, height: 38)

                            Image(systemName: contact.icon)
                                .font(.system(size: 15))
                                .foregroundColor(Color("accentBlue"))
                        }

                        VStack(alignment: .leading, spacing: 2) {
                            Text(contact.name)
                                .font(.bodyMedium)
                                .foregroundColor(Color("textPrimary"))

                            Text(contact.detail)
                                .font(.caption)
                                .foregroundColor(Color("accentBlue"))
                        }

                        Spacer()
                    }
                    .padding(10)
                    .background(Color("bgTertiary").opacity(0.5))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal, 20)
    }

    // MARK: - Helpers

    private func sectionTitle(_ title: String, icon: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundColor(Color("accentBlue"))

            Text(title)
                .font(.heading3)
                .foregroundColor(Color("textPrimary"))
        }
    }
}
