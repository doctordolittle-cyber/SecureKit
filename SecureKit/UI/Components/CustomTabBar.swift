import SwiftUI

enum TabItem: Int, CaseIterable {
    case vault
    case generator
    case threats
    case security
    case settings

    var title: String {
        switch self {
        case .vault: return "Vault"
        case .generator: return "Generator"
        case .threats: return "Threats"
        case .security: return "Security"
        case .settings: return "Settings"
        }
    }

    var icon: String {
        switch self {
        case .vault: return "lock.shield.fill"
        case .generator: return "key.fill"
        case .threats: return "exclamationmark.shield.fill"
        case .security: return "checkmark.shield.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: TabItem
    @Namespace private var animation

    var body: some View {
        HStack(spacing: 0) {
            ForEach(TabItem.allCases, id: \.rawValue) { tab in
                tabButton(tab)
            }
        }
        .padding(.horizontal, 8)
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(
            Color("tabBarBg")
                .overlay(
                    Rectangle()
                        .fill(Color("dividerBorder"))
                        .frame(height: 0.5),
                    alignment: .top
                )
                .ignoresSafeArea(edges: .bottom)
        )
    }

    private func tabButton(_ tab: TabItem) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                selectedTab = tab
            }
        } label: {
            VStack(spacing: 3) {
                ZStack {
                    if selectedTab == tab {
                        Circle()
                            .fill(Color("accentBlue").opacity(0.15))
                            .frame(width: 36, height: 36)
                            .matchedGeometryEffect(id: "tabBg", in: animation)
                    }

                    Image(systemName: tab.icon)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(selectedTab == tab ? Color("tabBarActive") : Color("tabBarInactive"))
                }
                .frame(width: 36, height: 36)

                Text(tab.title)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(selectedTab == tab ? Color("tabBarActive") : Color("tabBarInactive"))
            }
            .frame(maxWidth: .infinity)
        }
    }
}
