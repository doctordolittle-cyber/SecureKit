import SwiftUI

enum ThreatCategory: String, CaseIterable {
    case all = "All"
    case phishing = "Phishing"
    case identity = "Identity Theft"
    case financial = "Financial Fraud"
    case malware = "Malware"
    case socialEng = "Social Engineering"
    case privacy = "Privacy"
    case harassment = "Harassment"
    case mobile = "Mobile"
    case network = "Network"

    var icon: String {
        switch self {
        case .all: return "square.grid.2x2.fill"
        case .phishing: return "envelope.fill"
        case .identity: return "person.fill"
        case .financial: return "creditcard.fill"
        case .malware: return "ladybug.fill"
        case .socialEng: return "person.2.fill"
        case .privacy: return "eye.slash.fill"
        case .harassment: return "hand.raised.slash.fill"
        case .mobile: return "iphone"
        case .network: return "wifi.slash"
        }
    }

    var color: Color {
        switch self {
        case .all: return Color("accentBlue")
        case .phishing: return Color("accentBlue")
        case .identity: return Color("accentPurple")
        case .financial: return Color("weakPassword")
        case .malware: return Color("breached")
        case .socialEng: return Color("mediumPassword")
        case .privacy: return Color("matrixGreen")
        case .harassment: return Color("accentPurple")
        case .mobile: return Color("accentBlue")
        case .network: return Color("mediumPassword")
        }
    }
}

struct ThreatStep: Identifiable {
    let id = UUID()
    let number: Int
    let title: String
    let description: String
}

struct ThreatContact: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let icon: String
}

struct CyberThreat: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let category: ThreatCategory
    let severity: ThreatSeverity
    let overview: String
    let howItWorks: String
    let steps: [ThreatStep]
    let contacts: [ThreatContact]
    let preventionTips: [String]
}

enum ThreatSeverity: String {
    case critical = "Critical"
    case high = "High"
    case medium = "Medium"

    var color: Color {
        switch self {
        case .critical: return Color("breached")
        case .high: return Color("mediumPassword")
        case .medium: return Color("accentBlue")
        }
    }
}
