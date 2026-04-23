import SwiftUI

extension Font {
    // MARK: - JetBrains Mono (passwords, codes, technical text)
    static let password = Font.custom("JetBrainsMono-Regular", size: 18)
    static let passwordLarge = Font.custom("JetBrainsMono-Bold", size: 24)
    static let codeSmall = Font.custom("JetBrainsMono-Regular", size: 14)
    static let codeMedium = Font.custom("JetBrainsMono-Regular", size: 16)
    static let codeLarge = Font.custom("JetBrainsMono-Bold", size: 28)

    // MARK: - Orbitron (headings, cybersecurity feel)
    static let heading1 = Font.custom("Orbitron-Black", size: 32)
    static let heading2 = Font.custom("Orbitron-Bold", size: 24)
    static let heading3 = Font.custom("Orbitron-Regular", size: 18)
    static let heading4 = Font.custom("Orbitron-Bold", size: 16)
    static let tabLabel = Font.custom("Orbitron-Regular", size: 10)
    static let scoreDisplay = Font.custom("Orbitron-Black", size: 60)
    static let buttonOrbitron = Font.custom("Orbitron-Bold", size: 16)

    // MARK: - Inter (body text, descriptions, labels)
    static let bodyRegular = Font.custom("Inter18pt-Regular", size: 16)
    static let bodyMedium = Font.custom("Inter18pt-Medium", size: 16)
    static let bodySemiBold = Font.custom("Inter18pt-SemiBold", size: 16)
    static let captionRegular = Font.custom("Inter18pt-Regular", size: 14)
    static let captionMedium = Font.custom("Inter18pt-Medium", size: 14)
    static let smallLabel = Font.custom("Inter18pt-Regular", size: 12)
    static let largeSemiBold = Font.custom("Inter18pt-SemiBold", size: 18)
}
