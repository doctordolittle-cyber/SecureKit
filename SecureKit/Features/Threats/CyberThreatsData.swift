import Foundation

let cyberThreats: [CyberThreat] = [

    // MARK: - 1. Email Phishing
    CyberThreat(
        title: "Email Phishing",
        subtitle: "Fake emails that steal your credentials",
        icon: "envelope.fill",
        category: .phishing,
        severity: .critical,
        overview: "Attackers send fraudulent emails pretending to be from trusted companies (banks, Apple, Google) to trick you into clicking malicious links or entering your login credentials on fake websites.",
        howItWorks: "You receive an email that looks legitimate with urgent language like 'Your account has been compromised' or 'Verify your identity immediately.' The link leads to a fake website that captures everything you type.",
        steps: [
            ThreatStep(number: 1, title: "Don't Click Any Links", description: "If you receive a suspicious email, do not click any links or download attachments. Hover over links to see the real URL destination."),
            ThreatStep(number: 2, title: "Verify the Sender", description: "Check the actual email address (not just the display name). Look for misspellings like 'support@app1e.com' instead of 'support@apple.com'."),
            ThreatStep(number: 3, title: "Go Directly to the Website", description: "Instead of clicking links, open your browser and type the official website URL manually. Log in there to check for any real alerts."),
            ThreatStep(number: 4, title: "Report the Email", description: "Mark the email as phishing/spam in your email client. Forward it to the impersonated company's abuse team (e.g., reportphishing@apple.com)."),
            ThreatStep(number: 5, title: "If You Already Clicked", description: "Immediately change your password for the affected account. Enable two-factor authentication. Check for unauthorized transactions or changes."),
            ThreatStep(number: 6, title: "Scan Your Device", description: "Run a full antivirus scan if you downloaded any attachments. Update your operating system and browser to the latest version.")
        ],
        contacts: [
            ThreatContact(name: "FTC Report Fraud", detail: "reportfraud.ftc.gov", icon: "building.columns.fill"),
            ThreatContact(name: "Anti-Phishing Working Group", detail: "reportphishing@apwg.org", icon: "envelope.fill"),
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled")
        ],
        preventionTips: [
            "Enable two-factor authentication on all accounts",
            "Use a password manager to auto-fill only on legitimate sites",
            "Keep your email spam filters enabled",
            "Never share passwords or codes via email"
        ]
    ),

    // MARK: - 2. SMS Phishing (Smishing)
    CyberThreat(
        title: "SMS Phishing (Smishing)",
        subtitle: "Malicious text messages with fake links",
        icon: "message.fill",
        category: .phishing,
        severity: .high,
        overview: "Smishing uses text messages to trick victims into clicking malicious links or calling fake phone numbers. Messages often claim to be from banks, delivery services, or government agencies.",
        howItWorks: "You receive a text saying 'Your package delivery failed' or 'Suspicious activity on your bank account' with a link. The link leads to a credential-stealing website or triggers malware download.",
        steps: [
            ThreatStep(number: 1, title: "Don't Tap the Link", description: "Never tap links in unexpected text messages, especially from unknown numbers or short codes."),
            ThreatStep(number: 2, title: "Don't Reply", description: "Don't reply to the message, even with 'STOP.' Replying confirms your number is active and leads to more scam messages."),
            ThreatStep(number: 3, title: "Verify Independently", description: "If the message claims to be from your bank or a delivery service, call them directly using the official number from their website."),
            ThreatStep(number: 4, title: "Block and Report", description: "Block the sender's number. On iPhone, forward the message to 7726 (SPAM) to report it to your carrier."),
            ThreatStep(number: 5, title: "If You Clicked", description: "Disconnect from the internet. Run a security scan. Change passwords for any accounts you may have entered credentials for."),
            ThreatStep(number: 6, title: "Monitor Your Accounts", description: "Watch your bank statements and credit reports for unauthorized activity over the next 30-90 days.")
        ],
        contacts: [
            ThreatContact(name: "Forward to SPAM", detail: "Forward message to 7726", icon: "phone.fill"),
            ThreatContact(name: "FTC", detail: "ftc.gov/complaint", icon: "building.columns.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Enable spam filtering on your phone",
            "Don't store sensitive data in text messages",
            "Be suspicious of urgency in messages",
            "Use apps like Truecaller to identify unknown senders"
        ]
    ),

    // MARK: - 3. Voice Phishing (Vishing)
    CyberThreat(
        title: "Voice Phishing (Vishing)",
        subtitle: "Phone call scams impersonating authorities",
        icon: "phone.down.fill",
        category: .socialEng,
        severity: .high,
        overview: "Criminals call pretending to be from your bank, tech support, government (IRS, Social Security), or law enforcement. They use fear and urgency to extract personal information or money.",
        howItWorks: "The caller may spoof a legitimate phone number so it appears real on your caller ID. They create panic by claiming your account is frozen, you owe taxes, or a warrant is issued for your arrest.",
        steps: [
            ThreatStep(number: 1, title: "Hang Up Immediately", description: "If you feel pressured or something seems off, hang up. Legitimate organizations will never threaten you over the phone."),
            ThreatStep(number: 2, title: "Don't Share Personal Info", description: "Never give out your Social Security number, bank account details, passwords, or verification codes over the phone."),
            ThreatStep(number: 3, title: "Call Back on Official Number", description: "Look up the organization's official phone number independently. Call them back to verify if the call was real."),
            ThreatStep(number: 4, title: "Document the Call", description: "Write down the caller's number, what they said, and when they called. This helps when filing a report."),
            ThreatStep(number: 5, title: "Report the Scam", description: "Report the call to the FTC and your phone carrier. If they impersonated a specific company, notify that company too."),
            ThreatStep(number: 6, title: "Block the Number", description: "Block the caller and enable call screening features on your phone to reduce future scam calls.")
        ],
        contacts: [
            ThreatContact(name: "FTC Do Not Call", detail: "donotcall.gov", icon: "phone.down.fill"),
            ThreatContact(name: "IRS Scam Reporting", detail: "tigta.gov", icon: "building.columns.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Register on the National Do Not Call Registry",
            "Use call-screening apps and features",
            "Remember: government agencies communicate by mail first",
            "Never make payments via gift cards or wire transfers"
        ]
    ),

    // MARK: - 4. Identity Theft
    CyberThreat(
        title: "Identity Theft",
        subtitle: "Someone using your personal information",
        icon: "person.badge.minus",
        category: .identity,
        severity: .critical,
        overview: "Identity theft occurs when someone steals your personal information (SSN, date of birth, address) to open accounts, file tax returns, or commit fraud in your name.",
        howItWorks: "Thieves obtain your data through data breaches, stolen mail, phishing, or social engineering. They then apply for credit cards, loans, or government benefits using your identity.",
        steps: [
            ThreatStep(number: 1, title: "Place a Fraud Alert", description: "Contact one of the three credit bureaus (Equifax, Experian, TransUnion) to place a fraud alert. They must notify the other two."),
            ThreatStep(number: 2, title: "Freeze Your Credit", description: "Place a credit freeze at all three bureaus. This prevents anyone from opening new accounts in your name."),
            ThreatStep(number: 3, title: "File an FTC Report", description: "Go to IdentityTheft.gov and file a report. This creates a recovery plan and provides an official identity theft report."),
            ThreatStep(number: 4, title: "File a Police Report", description: "Bring your FTC Identity Theft Report to your local police department. Get a copy of the police report for your records."),
            ThreatStep(number: 5, title: "Close Fraudulent Accounts", description: "Contact each company where fraud occurred. Send them your identity theft report and request account closure in writing."),
            ThreatStep(number: 6, title: "Review Your Reports", description: "Get free credit reports from AnnualCreditReport.com. Look for accounts you didn't open, addresses you don't recognize, and inquiries you didn't make."),
            ThreatStep(number: 7, title: "Ongoing Monitoring", description: "Set up credit monitoring alerts. Check your reports regularly for at least 12 months. Consider an identity theft protection service.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "IdentityTheft.gov", detail: "identitytheft.gov", icon: "shield.lefthalf.filled")
        ],
        preventionTips: [
            "Shred documents with personal information",
            "Use strong, unique passwords for all accounts",
            "Monitor your credit reports regularly",
            "Be cautious about sharing personal info online"
        ]
    ),

    // MARK: - 5. Credit Card Fraud
    CyberThreat(
        title: "Credit Card Fraud",
        subtitle: "Unauthorized use of your card details",
        icon: "creditcard.fill",
        category: .financial,
        severity: .critical,
        overview: "Credit card fraud involves unauthorized use of your card information to make purchases or withdraw funds. Card details can be stolen through skimmers, data breaches, or online theft.",
        howItWorks: "Criminals steal card data using physical skimmers on ATMs, hacking online stores, intercepting unencrypted transactions, or buying stolen card numbers on the dark web.",
        steps: [
            ThreatStep(number: 1, title: "Call Your Bank Immediately", description: "Report the fraud to your card issuer as soon as you notice unauthorized charges. Request to freeze or cancel the compromised card."),
            ThreatStep(number: 2, title: "Document Everything", description: "Write down all fraudulent transactions with dates, amounts, and merchants. Screenshot your statements if viewing online."),
            ThreatStep(number: 3, title: "File a Dispute", description: "Formally dispute each unauthorized charge with your bank. Under the Fair Credit Billing Act, your liability is limited to $50 (often $0)."),
            ThreatStep(number: 4, title: "Request a New Card", description: "Get a new card with a different number. Update all automatic payments linked to the old card number."),
            ThreatStep(number: 5, title: "File a Police Report", description: "For significant fraud, file a report with local police. Some banks require this for claim processing."),
            ThreatStep(number: 6, title: "Monitor Statements", description: "Carefully review all statements for the next 6 months. Set up real-time transaction alerts with your bank.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "FTC", detail: "ftc.gov/complaint", icon: "building.columns.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Enable transaction alerts for all purchases",
            "Use virtual card numbers for online shopping",
            "Cover your PIN when entering it at terminals",
            "Check ATMs for physical skimming devices"
        ]
    ),

    // MARK: - 6. Ransomware
    CyberThreat(
        title: "Ransomware Attack",
        subtitle: "Malware that locks your files for ransom",
        icon: "lock.rectangle.fill",
        category: .malware,
        severity: .critical,
        overview: "Ransomware encrypts your files and demands payment (usually cryptocurrency) for the decryption key. It can spread through email attachments, malicious downloads, or network vulnerabilities.",
        howItWorks: "After infecting your device, ransomware silently encrypts documents, photos, and other files. A ransom note appears demanding payment within a deadline, threatening permanent file deletion.",
        steps: [
            ThreatStep(number: 1, title: "Disconnect Immediately", description: "Unplug your device from the internet and any network connections. Remove USB drives and external storage to prevent spread."),
            ThreatStep(number: 2, title: "Don't Pay the Ransom", description: "Payment doesn't guarantee file recovery. It funds criminal operations and marks you as a willing target for future attacks."),
            ThreatStep(number: 3, title: "Document the Attack", description: "Take photos of the ransom message. Note the file extension of encrypted files and any email/bitcoin addresses shown."),
            ThreatStep(number: 4, title: "Report to Authorities", description: "File a report with the FBI's IC3 (ic3.gov) and local law enforcement. Report to CISA (cisa.gov) for critical infrastructure."),
            ThreatStep(number: 5, title: "Check for Decryptors", description: "Visit nomoreransom.org — a collaborative project that provides free decryption tools for many ransomware variants."),
            ThreatStep(number: 6, title: "Restore from Backup", description: "If you have clean backups, wipe the infected system completely and restore. Verify backups aren't also encrypted."),
            ThreatStep(number: 7, title: "Strengthen Defenses", description: "Update all software, implement regular backups (3-2-1 rule), and use endpoint protection software.")
        ],
        contacts: [
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "CISA", detail: "cisa.gov/ransomware", icon: "building.columns.fill"),
            ThreatContact(name: "No More Ransom", detail: "nomoreransom.org", icon: "key.fill")
        ],
        preventionTips: [
            "Maintain offline backups (3-2-1 rule)",
            "Keep all software and OS updated",
            "Don't open unexpected email attachments",
            "Use reputable antivirus/anti-malware software"
        ]
    ),

    // MARK: - 7. Social Media Account Hacking
    CyberThreat(
        title: "Social Media Hacking",
        subtitle: "Unauthorized access to your social accounts",
        icon: "person.crop.circle.badge.minus",
        category: .identity,
        severity: .high,
        overview: "Hackers gain access to your social media accounts to impersonate you, scam your contacts, steal personal information, or spread malicious content.",
        howItWorks: "Attackers use credential stuffing (leaked passwords from other breaches), phishing, session hijacking, or social engineering to gain access to your accounts.",
        steps: [
            ThreatStep(number: 1, title: "Try to Regain Access", description: "Use the platform's 'Forgot Password' or 'Account Recovery' feature immediately. Use a trusted device and email/phone."),
            ThreatStep(number: 2, title: "Use Platform Recovery", description: "If locked out, use the platform's official recovery process (Facebook: facebook.com/hacked, Instagram: help center, etc.)."),
            ThreatStep(number: 3, title: "Change Password", description: "Once recovered, change to a strong, unique password immediately. Don't reuse passwords from other accounts."),
            ThreatStep(number: 4, title: "Enable 2FA", description: "Turn on two-factor authentication using an authenticator app (not SMS if possible). This prevents future unauthorized access."),
            ThreatStep(number: 5, title: "Review Account Activity", description: "Check login history, connected apps, and recent posts/messages. Remove any unauthorized apps and undo changes made by the hacker."),
            ThreatStep(number: 6, title: "Warn Your Contacts", description: "Post or message your contacts that your account was compromised. The hacker may have sent scam messages to people you know.")
        ],
        contacts: [
            ThreatContact(name: "Facebook/Meta", detail: "facebook.com/hacked", icon: "globe"),
            ThreatContact(name: "Instagram", detail: "help.instagram.com", icon: "camera.fill"),
            ThreatContact(name: "Twitter/X", detail: "help.twitter.com", icon: "bubble.left.fill")
        ],
        preventionTips: [
            "Use unique passwords for each social platform",
            "Enable two-factor authentication everywhere",
            "Review connected third-party apps regularly",
            "Be cautious of DMs with links, even from friends"
        ]
    ),

    // MARK: - 8. Wi-Fi Eavesdropping
    CyberThreat(
        title: "Wi-Fi Eavesdropping",
        subtitle: "Hackers intercepting data on public Wi-Fi",
        icon: "wifi.slash",
        category: .network,
        severity: .high,
        overview: "On unsecured public Wi-Fi networks (cafes, airports, hotels), attackers can intercept your internet traffic to capture passwords, emails, and other sensitive data.",
        howItWorks: "Attackers set up rogue hotspots or use packet sniffing tools on shared networks. They perform man-in-the-middle attacks to intercept unencrypted data between your device and the internet.",
        steps: [
            ThreatStep(number: 1, title: "Disconnect Immediately", description: "If you suspect your connection is compromised, disconnect from the Wi-Fi network right away."),
            ThreatStep(number: 2, title: "Change Compromised Passwords", description: "If you entered any passwords while on the network, change them immediately from a secure connection."),
            ThreatStep(number: 3, title: "Check for Unauthorized Access", description: "Review recent activity on all accounts you accessed while on the public network."),
            ThreatStep(number: 4, title: "Enable 2FA", description: "Activate two-factor authentication on all important accounts as a safety net."),
            ThreatStep(number: 5, title: "Forget the Network", description: "Remove the Wi-Fi network from your saved networks to prevent automatic reconnection."),
            ThreatStep(number: 6, title: "Use VPN Going Forward", description: "Install a reputable VPN app and always activate it before connecting to any public Wi-Fi network.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "FTC", detail: "ftc.gov/complaint", icon: "building.columns.fill")
        ],
        preventionTips: [
            "Always use a VPN on public Wi-Fi",
            "Verify the exact network name with staff",
            "Avoid accessing banking on public networks",
            "Use cellular data for sensitive transactions"
        ]
    ),

    // MARK: - 9. SIM Swapping
    CyberThreat(
        title: "SIM Swapping",
        subtitle: "Hijacking your phone number",
        icon: "simcard.fill",
        category: .mobile,
        severity: .critical,
        overview: "Attackers convince your mobile carrier to transfer your phone number to their SIM card. This gives them access to your calls, texts, and any 2FA codes sent via SMS.",
        howItWorks: "Using social engineering or bribed carrier employees, criminals port your number to a new SIM. They then intercept your 2FA codes to break into bank accounts, crypto wallets, and email.",
        steps: [
            ThreatStep(number: 1, title: "Contact Your Carrier Immediately", description: "Call your mobile carrier from another phone. Explain your number was stolen and request immediate transfer back."),
            ThreatStep(number: 2, title: "Set Carrier PIN/Passphrase", description: "Add a PIN or passphrase to your carrier account that must be provided for any changes (port protection)."),
            ThreatStep(number: 3, title: "Secure Your Accounts", description: "Change passwords on all important accounts. Switch from SMS-based 2FA to authenticator apps or hardware keys."),
            ThreatStep(number: 4, title: "Check Financial Accounts", description: "Review all bank accounts and crypto wallets for unauthorized transactions. Contact your bank's fraud department."),
            ThreatStep(number: 5, title: "File Reports", description: "File a complaint with the FCC and a police report. Document everything for potential fraud claims."),
            ThreatStep(number: 6, title: "Monitor Your Credit", description: "Place a fraud alert and credit freeze. The attacker may have obtained enough info for identity theft.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "FCC Complaints", detail: "fcc.gov/consumers/guides/filing-informal-complaint", icon: "building.columns.fill"),
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled")
        ],
        preventionTips: [
            "Set a PORT FREEZE or PIN with your carrier",
            "Use authenticator apps instead of SMS for 2FA",
            "Don't share your phone number publicly online",
            "Consider a Google Voice number for sensitive accounts"
        ]
    ),

    // MARK: - 10. Spyware & Stalkerware
    CyberThreat(
        title: "Spyware & Stalkerware",
        subtitle: "Hidden software monitoring your activity",
        icon: "eye.slash.circle.fill",
        category: .malware,
        severity: .critical,
        overview: "Spyware is malicious software secretly installed on your device to monitor keystrokes, messages, calls, location, and camera/microphone without your knowledge.",
        howItWorks: "It can be installed via malicious apps, physical access to your device, or phishing. Stalkerware is often installed by abusive partners or employers without consent.",
        steps: [
            ThreatStep(number: 1, title: "Check for Warning Signs", description: "Look for unusual battery drain, increased data usage, device overheating, or strange background noises during calls."),
            ThreatStep(number: 2, title: "Review Installed Apps", description: "Go through all installed apps. Look for apps you don't recognize, especially ones with device admin privileges."),
            ThreatStep(number: 3, title: "Check Permissions", description: "Review app permissions in Settings. Revoke camera, microphone, and location access from suspicious apps."),
            ThreatStep(number: 4, title: "Update Your Device", description: "Update to the latest OS version. Many spyware tools exploit known vulnerabilities in older software."),
            ThreatStep(number: 5, title: "Factory Reset if Needed", description: "For severe infections, back up important data and perform a factory reset. Don't restore from a backup that may contain spyware."),
            ThreatStep(number: 6, title: "Secure Physical Access", description: "Change your device passcode. Enable biometric lock. Don't leave your device unattended."),
            ThreatStep(number: 7, title: "Seek Help if Stalkerware", description: "If installed by an abusive person, contact the National Domestic Violence Hotline before removing it, as removal may escalate the situation.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "Coalition Against Stalkerware", detail: "stopstalkerware.org", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Keep your device physically secure at all times",
            "Only install apps from official stores",
            "Regularly review app permissions",
            "Use a strong passcode and biometric lock"
        ]
    ),

    // MARK: - 11. Online Shopping Scams
    CyberThreat(
        title: "Online Shopping Scams",
        subtitle: "Fake stores and too-good-to-be-true deals",
        icon: "cart.fill",
        category: .financial,
        severity: .high,
        overview: "Fraudulent websites imitate legitimate online stores, offering unrealistic discounts to lure victims into paying for products that never arrive or providing payment details to criminals.",
        howItWorks: "Scammers create professional-looking websites with stolen product images and fake reviews. They advertise heavily on social media with prices 70-90% below retail. After payment, victims receive nothing or counterfeit goods.",
        steps: [
            ThreatStep(number: 1, title: "Stop Further Transactions", description: "If you've paid, don't make any additional payments. Cancel any pending orders if possible."),
            ThreatStep(number: 2, title: "Contact Your Bank", description: "Dispute the charge with your credit card company or bank. Credit cards offer better fraud protection than debit cards."),
            ThreatStep(number: 3, title: "Document Everything", description: "Save order confirmations, emails, website screenshots, and any communication with the seller."),
            ThreatStep(number: 4, title: "Report the Scam", description: "Report to the FTC, BBB, and the platform where you found the ad (Facebook, Instagram, Google)."),
            ThreatStep(number: 5, title: "Monitor Your Card", description: "If you entered card details on the fake site, consider getting a new card number from your bank."),
            ThreatStep(number: 6, title: "Leave Reviews/Warnings", description: "Report the fake site to Google Safe Browsing and leave warnings on scam-tracking sites like ScamAdvisor.")
        ],
        contacts: [
            ThreatContact(name: "FTC", detail: "reportfraud.ftc.gov", icon: "building.columns.fill"),
            ThreatContact(name: "BBB Scam Tracker", detail: "bbb.org/scamtracker", icon: "magnifyingglass"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Research stores before buying (check reviews on external sites)",
            "Use credit cards (not debit) for online purchases",
            "Be skeptical of prices that are too good to be true",
            "Check for HTTPS and verify the domain name carefully"
        ]
    ),

    // MARK: - 12. Romance Scams
    CyberThreat(
        title: "Romance Scams",
        subtitle: "Fake relationships to steal money",
        icon: "heart.slash.fill",
        category: .socialEng,
        severity: .high,
        overview: "Scammers create fake profiles on dating apps and social media to build romantic relationships. After gaining trust, they fabricate emergencies to extract money from victims.",
        howItWorks: "The scammer builds an emotional connection over weeks or months, often claiming to be overseas military, an oil rig worker, or a doctor. They eventually ask for money for 'emergencies,' flights, or medical bills.",
        steps: [
            ThreatStep(number: 1, title: "Stop All Payments", description: "Immediately cease sending any money. No matter what story they tell, do not send more."),
            ThreatStep(number: 2, title: "Don't Feel Ashamed", description: "Romance scams are sophisticated operations. Victims include people of all ages and backgrounds. It's not your fault."),
            ThreatStep(number: 3, title: "Preserve Evidence", description: "Save all messages, photos, transaction records, and account information before blocking the scammer."),
            ThreatStep(number: 4, title: "Report to Platform", description: "Report the fake profile to the dating app/site. This helps protect other potential victims."),
            ThreatStep(number: 5, title: "File Official Reports", description: "Report to the FTC (reportfraud.ftc.gov) and FBI IC3 (ic3.gov). Include all evidence you've gathered."),
            ThreatStep(number: 6, title: "Seek Support", description: "Talk to trusted friends or family. Consider counseling — the emotional impact of these scams can be significant.")
        ],
        contacts: [
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "FTC", detail: "reportfraud.ftc.gov", icon: "building.columns.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Reverse-image search profile photos",
            "Be suspicious if they avoid video calls",
            "Never send money to someone you haven't met in person",
            "Watch for stories designed to make you feel sympathy"
        ]
    ),

    // MARK: - 13. Business Email Compromise
    CyberThreat(
        title: "Business Email Compromise",
        subtitle: "Impersonating executives to steal funds",
        icon: "briefcase.fill",
        category: .phishing,
        severity: .critical,
        overview: "BEC scams target businesses by impersonating executives, vendors, or partners. Attackers send emails requesting urgent wire transfers or changes to payment details.",
        howItWorks: "After researching a company's structure, attackers spoof or hack an executive's email. They request urgent payments or redirect legitimate invoices to their own bank accounts.",
        steps: [
            ThreatStep(number: 1, title: "Verify via Phone", description: "Always call the person directly (using a known number, not from the email) to confirm any payment requests or changes."),
            ThreatStep(number: 2, title: "Contact Your Bank", description: "If a fraudulent transfer was made, contact your bank immediately. Wire recalls are time-sensitive — act within hours."),
            ThreatStep(number: 3, title: "Report to FBI IC3", description: "File a complaint at ic3.gov. For recent wire transfers, the FBI's Recovery Asset Team may be able to freeze the funds."),
            ThreatStep(number: 4, title: "Secure Email Accounts", description: "Change passwords and enable 2FA on all business email accounts. Check for forwarding rules set up by attackers."),
            ThreatStep(number: 5, title: "Notify Affected Parties", description: "Inform vendors, clients, and partners whose information may have been compromised."),
            ThreatStep(number: 6, title: "Implement Controls", description: "Establish multi-person approval for wire transfers. Require verbal confirmation for payment changes.")
        ],
        contacts: [
            ThreatContact(name: "FBI IC3", detail: "ic3.gov (file within 72 hours)", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "Secret Service", detail: "For cases over $100K", icon: "star.fill")
        ],
        preventionTips: [
            "Implement two-person approval for transfers",
            "Verify payment changes via phone call",
            "Train employees to recognize BEC attempts",
            "Use email authentication (SPF, DKIM, DMARC)"
        ]
    ),

    // MARK: - 14. Cryptojacking
    CyberThreat(
        title: "Cryptojacking",
        subtitle: "Secret cryptocurrency mining on your device",
        icon: "bitcoinsign.circle.fill",
        category: .malware,
        severity: .medium,
        overview: "Cryptojacking uses your device's processing power to mine cryptocurrency without your knowledge. It dramatically slows your device and increases energy consumption.",
        howItWorks: "Malicious scripts run in your browser or installed malware uses your CPU/GPU in the background. Your device becomes slow, hot, and battery drains rapidly while criminals earn cryptocurrency.",
        steps: [
            ThreatStep(number: 1, title: "Check Resource Usage", description: "Open Activity Monitor (Mac) or Task Manager (PC). Look for processes using abnormally high CPU. On phones, check battery usage by app."),
            ThreatStep(number: 2, title: "Close Browser Tabs", description: "If CPU drops after closing browser tabs, the mining script was browser-based. Identify which site was responsible."),
            ThreatStep(number: 3, title: "Remove Suspicious Apps", description: "Uninstall any recently installed apps or browser extensions you don't recognize."),
            ThreatStep(number: 4, title: "Run Antivirus Scan", description: "Perform a full system scan with updated antivirus software to detect and remove mining malware."),
            ThreatStep(number: 5, title: "Install Ad Blocker", description: "Use a browser extension like uBlock Origin that blocks known cryptomining scripts."),
            ThreatStep(number: 6, title: "Update Everything", description: "Update your browser, OS, and all apps to patch vulnerabilities that allowed the mining code to run.")
        ],
        contacts: [
            ThreatContact(name: "FTC", detail: "ftc.gov/complaint", icon: "building.columns.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Use ad/script blockers in your browser",
            "Monitor your device performance regularly",
            "Keep all software updated",
            "Only install apps from trusted sources"
        ]
    ),

    // MARK: - 15. Data Breach Exposure
    CyberThreat(
        title: "Data Breach Exposure",
        subtitle: "Your information leaked in a company hack",
        icon: "server.rack",
        category: .privacy,
        severity: .high,
        overview: "When companies are hacked, your personal data (email, password, address, SSN, financial info) may be exposed and sold on the dark web.",
        howItWorks: "Hackers breach a company's database and steal customer records. This data is then sold on dark web forums. Criminals use it for account takeovers, identity theft, and targeted phishing.",
        steps: [
            ThreatStep(number: 1, title: "Check If You're Affected", description: "Visit haveibeenpwned.com and enter your email to see which breaches include your data."),
            ThreatStep(number: 2, title: "Change Compromised Passwords", description: "Immediately change passwords for all accounts associated with the breached service. Use unique passwords everywhere."),
            ThreatStep(number: 3, title: "Enable 2FA", description: "Turn on two-factor authentication on all accounts, especially email, banking, and social media."),
            ThreatStep(number: 4, title: "Watch for Phishing", description: "After a breach, expect targeted phishing attempts. Be extra cautious with emails mentioning the breached company."),
            ThreatStep(number: 5, title: "Monitor Financial Accounts", description: "If financial data was exposed, monitor bank statements closely and consider a credit freeze."),
            ThreatStep(number: 6, title: "Consider Dark Web Monitoring", description: "Use services that monitor the dark web for your personal information appearing in new leaks.")
        ],
        contacts: [
            ThreatContact(name: "Have I Been Pwned", detail: "haveibeenpwned.com", icon: "magnifyingglass"),
            ThreatContact(name: "Credit Bureaus", detail: "Freeze your credit", icon: "building.columns.fill"),
            ThreatContact(name: "Breached Company", detail: "Check for their incident response page", icon: "envelope.fill")
        ],
        preventionTips: [
            "Use unique passwords for every account",
            "Sign up for breach notification services",
            "Minimize data you share with companies",
            "Use email aliases for different services"
        ]
    ),

    // MARK: - 16. Fake Tech Support
    CyberThreat(
        title: "Fake Tech Support",
        subtitle: "Scammers posing as Microsoft, Apple support",
        icon: "wrench.and.screwdriver.fill",
        category: .socialEng,
        severity: .high,
        overview: "Scammers contact you claiming to be tech support from Microsoft, Apple, or your ISP. They claim your device is infected and offer to 'fix' it while actually installing malware or charging for fake services.",
        howItWorks: "Pop-up warnings on websites tell you to 'call support immediately.' Or you receive unsolicited calls claiming your computer is sending error reports. They request remote access to install malware or steal data.",
        steps: [
            ThreatStep(number: 1, title: "Hang Up / Close the Page", description: "If you receive an unsolicited support call, hang up. If a pop-up appears, force-close the browser (don't click anything on the pop-up)."),
            ThreatStep(number: 2, title: "Don't Grant Remote Access", description: "Never allow remote access to your device from someone who contacted you first. Legitimate companies don't operate this way."),
            ThreatStep(number: 3, title: "If You Gave Access", description: "Disconnect from the internet immediately. Change all passwords from a different device. Run antivirus scans."),
            ThreatStep(number: 4, title: "If You Paid", description: "Contact your bank or credit card company to dispute the charge. Request a chargeback."),
            ThreatStep(number: 5, title: "Remove Remote Software", description: "Uninstall any software they had you install (TeamViewer, AnyDesk, etc.). Check for additional installed programs."),
            ThreatStep(number: 6, title: "Report the Scam", description: "Report to the FTC and the company being impersonated (Microsoft: microsoft.com/reportascam, Apple: reportphishing@apple.com).")
        ],
        contacts: [
            ThreatContact(name: "Microsoft Scam Report", detail: "microsoft.com/reportascam", icon: "desktopcomputer"),
            ThreatContact(name: "Apple Support", detail: "reportphishing@apple.com", icon: "apple.logo"),
            ThreatContact(name: "FTC", detail: "reportfraud.ftc.gov", icon: "building.columns.fill")
        ],
        preventionTips: [
            "Tech companies never make unsolicited support calls",
            "Close browser pop-ups using Task Manager if needed",
            "Keep your devices updated — no need for third-party 'cleaners'",
            "Bookmark official support pages"
        ]
    ),

    // MARK: - 17. Deepfake Scams
    CyberThreat(
        title: "Deepfake Scams",
        subtitle: "AI-generated fake video or audio",
        icon: "theatermasks.fill",
        category: .socialEng,
        severity: .high,
        overview: "Deepfakes use AI to create convincing fake videos or voice recordings of real people. Scammers use them for CEO fraud, blackmail, misinformation, and impersonating your family members.",
        howItWorks: "AI models can clone someone's voice from a short sample or create realistic video of them saying anything. Criminals use this to impersonate bosses requesting transfers or family members in fake emergencies.",
        steps: [
            ThreatStep(number: 1, title: "Verify Through Another Channel", description: "If you receive a suspicious video call or voice message, contact the person directly through a different communication method."),
            ThreatStep(number: 2, title: "Establish a Family Code Word", description: "Create a secret code word with family members that can be used to verify identity in emergency calls."),
            ThreatStep(number: 3, title: "Look for Telltale Signs", description: "Watch for unnatural blinking, lip sync issues, skin texture changes, or audio artifacts in suspected deepfakes."),
            ThreatStep(number: 4, title: "Don't Share on Impulse", description: "If the deepfake involves you, don't share it further. Report it to the platform where it appeared."),
            ThreatStep(number: 5, title: "Document and Report", description: "Save the content as evidence. Report to the platform, law enforcement, and the FBI if it involves fraud."),
            ThreatStep(number: 6, title: "Seek Legal Action", description: "Deepfakes used for harassment, blackmail, or fraud may be prosecutable. Consult with a lawyer about your options.")
        ],
        contacts: [
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "Social Media Platform", detail: "Report content directly", icon: "flag.fill"),
            ThreatContact(name: "Legal Aid", detail: "Consult a cyber law attorney", icon: "book.closed.fill")
        ],
        preventionTips: [
            "Limit personal videos/photos shared publicly online",
            "Create verification code words with family",
            "Be suspicious of urgent requests via video/voice",
            "Use tools like Microsoft Video Authenticator to detect fakes"
        ]
    ),

    // MARK: - 18. QR Code Scams
    CyberThreat(
        title: "QR Code Scams",
        subtitle: "Malicious QR codes leading to fake sites",
        icon: "qrcode.viewfinder",
        category: .phishing,
        severity: .medium,
        overview: "Scammers place malicious QR codes over legitimate ones (on parking meters, restaurant menus, flyers) or send them digitally. Scanning leads to phishing sites or triggers malware downloads.",
        howItWorks: "A tampered QR code redirects you to a fraudulent website that looks legitimate, prompting you to enter login credentials or payment information that goes directly to criminals.",
        steps: [
            ThreatStep(number: 1, title: "Preview Before Opening", description: "Use your phone's built-in QR scanner which shows the URL before opening. Check if the domain looks legitimate."),
            ThreatStep(number: 2, title: "Inspect Physical QR Codes", description: "Check if a sticker has been placed over the original QR code. If it looks tampered with, don't scan it."),
            ThreatStep(number: 3, title: "If You Entered Data", description: "If you entered credentials on a site from a QR code, change those passwords immediately from a trusted device."),
            ThreatStep(number: 4, title: "Report Tampered Codes", description: "Notify the business where you found the tampered QR code. Report to local authorities if in a public location."),
            ThreatStep(number: 5, title: "Check for Malware", description: "If the QR code triggered a download, delete the file immediately. Run a security scan on your device.")
        ],
        contacts: [
            ThreatContact(name: "FTC", detail: "reportfraud.ftc.gov", icon: "building.columns.fill"),
            ThreatContact(name: "Local Business", detail: "Alert them about tampered codes", icon: "building.fill")
        ],
        preventionTips: [
            "Always preview QR code URLs before opening",
            "Don't scan QR codes from untrusted sources",
            "Check for physical tampering on public QR codes",
            "Use a QR scanner that shows the destination URL"
        ]
    ),

    // MARK: - 19. Fake Apps
    CyberThreat(
        title: "Fake & Malicious Apps",
        subtitle: "Disguised malware in app stores",
        icon: "apps.iphone",
        category: .mobile,
        severity: .high,
        overview: "Malicious apps disguised as legitimate utilities, games, or tools infiltrate app stores. They steal data, display excessive ads, or subscribe users to expensive services without consent.",
        howItWorks: "Developers create apps mimicking popular ones with similar names and icons. Once installed, they request excessive permissions to access contacts, photos, messages, and financial data.",
        steps: [
            ThreatStep(number: 1, title: "Delete the App", description: "Remove the suspicious app immediately. On iPhone, hold the icon and select 'Remove App'. On Android, go to Settings > Apps."),
            ThreatStep(number: 2, title: "Check Subscriptions", description: "Go to Settings > Apple ID > Subscriptions. Cancel any unwanted subscriptions the app may have created."),
            ThreatStep(number: 3, title: "Review Permissions", description: "Check what the app had access to. If it accessed contacts or photos, be aware that data may already be captured."),
            ThreatStep(number: 4, title: "Change Passwords", description: "If the app was a fake login screen for another service, change the password for that service immediately."),
            ThreatStep(number: 5, title: "Report to App Store", description: "Report the app to Apple (via App Store) or Google (via Play Store) to help protect other users."),
            ThreatStep(number: 6, title: "Monitor for Charges", description: "Check bank and credit card statements for unauthorized charges. Dispute any you find.")
        ],
        contacts: [
            ThreatContact(name: "Apple Report", detail: "reportaproblem.apple.com", icon: "apple.logo"),
            ThreatContact(name: "Google Play Report", detail: "Flag in Play Store", icon: "flag.fill"),
            ThreatContact(name: "Your Bank", detail: "Dispute unauthorized charges", icon: "phone.fill")
        ],
        preventionTips: [
            "Check reviews and download counts before installing",
            "Verify the developer name matches the official company",
            "Review permission requests — a flashlight app shouldn't need contacts",
            "Keep your device's OS updated"
        ]
    ),

    // MARK: - 20. Cyberbullying
    CyberThreat(
        title: "Cyberbullying",
        subtitle: "Online harassment and intimidation",
        icon: "bubble.left.and.bubble.right.fill",
        category: .harassment,
        severity: .high,
        overview: "Cyberbullying involves using digital platforms to harass, threaten, embarrass, or intimidate someone. It can include sending threatening messages, spreading rumors, or sharing embarrassing content.",
        howItWorks: "Bullies use social media, messaging apps, gaming platforms, and forums to target victims. They may create fake accounts, spread edited photos, or organize group harassment campaigns.",
        steps: [
            ThreatStep(number: 1, title: "Don't Respond", description: "Don't engage with the bully. Responding often escalates the situation. They want a reaction."),
            ThreatStep(number: 2, title: "Save Evidence", description: "Screenshot all messages, posts, and interactions. Note dates, times, usernames, and platform details."),
            ThreatStep(number: 3, title: "Block the Bully", description: "Block them on all platforms. Use privacy settings to restrict who can contact you."),
            ThreatStep(number: 4, title: "Report to Platform", description: "Use the platform's reporting tools to report harassment. Most platforms have specific anti-bullying policies."),
            ThreatStep(number: 5, title: "Tell Someone You Trust", description: "Talk to a parent, teacher, school counselor, or trusted friend. You don't have to handle this alone."),
            ThreatStep(number: 6, title: "Contact Authorities if Threatened", description: "If there are threats of violence, contact law enforcement immediately. Cyberbullying is illegal in many jurisdictions.")
        ],
        contacts: [
            ThreatContact(name: "Crisis Text Line", detail: "Text HOME to 741741", icon: "message.fill"),
            ThreatContact(name: "StopBullying.gov", detail: "stopbullying.gov", icon: "hand.raised.fill"),
            ThreatContact(name: "Cyberbullying Research Center", detail: "cyberbullying.org", icon: "book.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Set social media accounts to private",
            "Think before sharing personal info online",
            "Build a strong support network offline",
            "Report harassment early — don't wait for it to escalate"
        ]
    ),

    // MARK: - 21. Sextortion
    CyberThreat(
        title: "Sextortion",
        subtitle: "Blackmail with intimate content",
        icon: "lock.open.fill",
        category: .harassment,
        severity: .critical,
        overview: "Sextortion is when someone threatens to share intimate images or information unless the victim pays money or provides more content. It's a serious crime that affects people of all ages.",
        howItWorks: "The attacker obtains or claims to have intimate photos/videos. They threaten to share them with family, friends, or publicly unless the victim pays or complies with demands.",
        steps: [
            ThreatStep(number: 1, title: "Don't Pay or Comply", description: "Paying doesn't stop the threats — it usually leads to more demands. Don't send additional content."),
            ThreatStep(number: 2, title: "Don't Delete Evidence", description: "Save all messages, emails, and threats as evidence. Screenshot everything including usernames and profile details."),
            ThreatStep(number: 3, title: "Report to Law Enforcement", description: "Contact local police and the FBI IC3. Sextortion is a federal crime. You are the victim, not the criminal."),
            ThreatStep(number: 4, title: "Report to the Platform", description: "Report the accounts involved to the social media platform. Most have expedited review for this type of abuse."),
            ThreatStep(number: 5, title: "Contact NCMEC", description: "If you're under 18, or the content involves a minor, contact the National Center for Missing & Exploited Children at CyberTipline.org."),
            ThreatStep(number: 6, title: "Seek Emotional Support", description: "This is an extremely distressing experience. Reach out to the Crisis Text Line or a counselor. Remember: this is not your fault.")
        ],
        contacts: [
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "NCMEC CyberTipline", detail: "cybertipline.org", icon: "exclamationmark.triangle.fill"),
            ThreatContact(name: "Crisis Text Line", detail: "Text HELLO to 741741", icon: "message.fill"),
            ThreatContact(name: "StopNCII.org", detail: "Remove intimate images", icon: "trash.fill")
        ],
        preventionTips: [
            "Be extremely cautious sharing intimate content digitally",
            "Use strong privacy settings on all accounts",
            "Be wary of people who quickly push for intimate content",
            "Remember: even 'disappearing' messages can be captured"
        ]
    ),

    // MARK: - 22. Cryptocurrency Scams
    CyberThreat(
        title: "Cryptocurrency Scams",
        subtitle: "Fake investments and wallet theft",
        icon: "dollarsign.circle.fill",
        category: .financial,
        severity: .critical,
        overview: "Crypto scams include fake investment platforms promising guaranteed returns, phishing for wallet credentials, rug pulls on new tokens, and fake giveaways impersonating celebrities.",
        howItWorks: "Scammers promise unrealistic returns ('Double your Bitcoin!'), create fake exchanges, send phishing links for wallet seed phrases, or pump-and-dump worthless tokens after attracting investors.",
        steps: [
            ThreatStep(number: 1, title: "Stop Sending Funds", description: "Immediately stop transferring any cryptocurrency. Don't send 'fees' to unlock supposed profits."),
            ThreatStep(number: 2, title: "Secure Your Wallet", description: "If you shared seed phrases or private keys, transfer remaining funds to a new wallet immediately."),
            ThreatStep(number: 3, title: "Document Everything", description: "Save wallet addresses, transaction IDs, website URLs, communication screenshots, and amounts lost."),
            ThreatStep(number: 4, title: "Report to Authorities", description: "File reports with the FBI IC3, FTC, and SEC (for investment fraud). Crypto transactions can sometimes be traced."),
            ThreatStep(number: 5, title: "Report to Exchange", description: "If the scammer's wallet is on a known exchange, report it to that exchange's support team for potential account freeze."),
            ThreatStep(number: 6, title: "Beware Recovery Scams", description: "Don't trust 'recovery services' that claim they can get your crypto back for a fee. These are almost always scams too.")
        ],
        contacts: [
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "SEC Complaint", detail: "sec.gov/tcr", icon: "building.columns.fill"),
            ThreatContact(name: "FTC", detail: "reportfraud.ftc.gov", icon: "building.columns.fill")
        ],
        preventionTips: [
            "Never share wallet seed phrases or private keys",
            "No legitimate investment guarantees returns",
            "Verify exchange URLs carefully — use bookmarks",
            "Use hardware wallets for significant holdings"
        ]
    ),

    // MARK: - 23. DDoS Attack
    CyberThreat(
        title: "DDoS Attack",
        subtitle: "Overwhelming services with traffic",
        icon: "network",
        category: .network,
        severity: .high,
        overview: "Distributed Denial of Service (DDoS) attacks flood websites or online services with massive traffic, making them unavailable. They can target businesses, gamers, or individuals.",
        howItWorks: "Attackers use botnets (networks of compromised devices) to send overwhelming amounts of traffic to a target, causing server overload and service disruption.",
        steps: [
            ThreatStep(number: 1, title: "Identify the Attack", description: "Symptoms include extremely slow loading, connection timeouts, or complete inability to access your services."),
            ThreatStep(number: 2, title: "Contact Your ISP/Host", description: "Notify your internet service provider or hosting company. They can implement upstream filtering."),
            ThreatStep(number: 3, title: "Enable DDoS Protection", description: "Use services like Cloudflare, AWS Shield, or Akamai to absorb and filter malicious traffic."),
            ThreatStep(number: 4, title: "Document the Attack", description: "Log timestamps, traffic patterns, and any ransom demands. This helps with investigation and insurance claims."),
            ThreatStep(number: 5, title: "Report to Authorities", description: "DDoS attacks are illegal. Report to the FBI IC3 and local law enforcement, especially if accompanied by ransom demands."),
            ThreatStep(number: 6, title: "Review Security", description: "After the attack, review your infrastructure for vulnerabilities. Implement rate limiting and traffic analysis tools.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "Cloudflare", detail: "cloudflare.com (DDoS protection)", icon: "shield.fill"),
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled")
        ],
        preventionTips: [
            "Use a CDN with DDoS protection",
            "Implement rate limiting on servers",
            "Keep IoT devices updated to prevent botnet recruitment",
            "Have an incident response plan ready"
        ]
    ),

    // MARK: - 24. Bluetooth Hacking
    CyberThreat(
        title: "Bluetooth Hacking",
        subtitle: "Exploiting Bluetooth to access your device",
        icon: "wave.3.right.circle.fill",
        category: .mobile,
        severity: .medium,
        overview: "Bluesnarfing and Bluebugging exploit Bluetooth vulnerabilities to access device data, intercept calls, or send messages without the owner's knowledge.",
        howItWorks: "Attackers within Bluetooth range (typically 30 feet) can exploit vulnerabilities in your device's Bluetooth stack to pair without authorization, access contacts, messages, and files.",
        steps: [
            ThreatStep(number: 1, title: "Turn Off Bluetooth", description: "Disable Bluetooth when you're not actively using it, especially in crowded public places."),
            ThreatStep(number: 2, title: "Remove Suspicious Pairings", description: "Check your Bluetooth paired devices list. Remove any device you don't recognize."),
            ThreatStep(number: 3, title: "Update Your Device", description: "Install the latest OS update, which patches known Bluetooth vulnerabilities."),
            ThreatStep(number: 4, title: "Check for Unauthorized Access", description: "Review recent file transfers, message logs, and account activity for signs of compromise."),
            ThreatStep(number: 5, title: "Reset Bluetooth Settings", description: "If you suspect compromise, reset your device's network settings to clear all Bluetooth data.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Keep Bluetooth off when not in use",
            "Set your device to 'non-discoverable' mode",
            "Don't accept pairing requests from unknown devices",
            "Keep your device's software up to date"
        ]
    ),

    // MARK: - 25. Password Spraying
    CyberThreat(
        title: "Password Spraying",
        subtitle: "Automated guessing of common passwords",
        icon: "key.fill",
        category: .identity,
        severity: .high,
        overview: "Unlike brute force (trying many passwords on one account), password spraying tries a few common passwords across many accounts to avoid lockout mechanisms.",
        howItWorks: "Attackers compile lists of user accounts (from breaches or company directories) and try passwords like 'Password123', 'Summer2024!', or 'Company1' across all of them.",
        steps: [
            ThreatStep(number: 1, title: "Check Login Alerts", description: "Review any failed login notifications or emails about sign-in attempts from unknown locations."),
            ThreatStep(number: 2, title: "Change Your Password", description: "Even if no breach occurred, change your password to a strong, unique one that's not based on common patterns."),
            ThreatStep(number: 3, title: "Enable 2FA", description: "Two-factor authentication prevents access even if your password is guessed correctly."),
            ThreatStep(number: 4, title: "Use a Password Manager", description: "Generate and store complex, unique passwords for every account. This eliminates the risk of common passwords."),
            ThreatStep(number: 5, title: "Check for Breaches", description: "Visit haveibeenpwned.com to see if your email appears in known breaches. Change all reused passwords.")
        ],
        contacts: [
            ThreatContact(name: "Have I Been Pwned", detail: "haveibeenpwned.com", icon: "magnifyingglass"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Use unique passwords of 16+ characters",
            "Never use patterns like Season+Year or Company+Number",
            "Enable account lockout notifications",
            "Use a password manager (like SecureKit!)"
        ]
    ),

    // MARK: - 26. Man-in-the-Middle Attack
    CyberThreat(
        title: "Man-in-the-Middle Attack",
        subtitle: "Intercepting your communications",
        icon: "arrow.left.arrow.right",
        category: .network,
        severity: .critical,
        overview: "In a MITM attack, an attacker secretly intercepts and potentially alters communication between two parties who believe they're communicating directly with each other.",
        howItWorks: "The attacker positions themselves between you and the server (via compromised Wi-Fi, DNS spoofing, or ARP poisoning). They can read, modify, or inject content into your traffic.",
        steps: [
            ThreatStep(number: 1, title: "Check for HTTPS", description: "Always verify the padlock icon in your browser. If you get certificate warnings, don't proceed — it may indicate an active MITM."),
            ThreatStep(number: 2, title: "Disconnect from Network", description: "If you suspect interception, disconnect immediately and switch to a trusted network or cellular data."),
            ThreatStep(number: 3, title: "Change Compromised Credentials", description: "From a secure connection, change passwords for any accounts you accessed during the suspected attack."),
            ThreatStep(number: 4, title: "Clear Browser Data", description: "Clear cookies and cached data. This removes any session tokens that may have been intercepted."),
            ThreatStep(number: 5, title: "Verify DNS Settings", description: "Check that your DNS settings haven't been changed to malicious servers. Use trusted DNS like 1.1.1.1 or 8.8.8.8."),
            ThreatStep(number: 6, title: "Use VPN", description: "Encrypt all your traffic with a VPN to prevent interception, especially on untrusted networks.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled")
        ],
        preventionTips: [
            "Always verify HTTPS — never ignore certificate warnings",
            "Use a VPN on all public networks",
            "Enable HSTS in your browser settings",
            "Use end-to-end encrypted messaging apps"
        ]
    ),

    // MARK: - 27. Doxxing
    CyberThreat(
        title: "Doxxing",
        subtitle: "Public exposure of private information",
        icon: "doc.text.magnifyingglass",
        category: .harassment,
        severity: .high,
        overview: "Doxxing is the malicious practice of researching and publicly broadcasting private or identifying information about someone, such as their real name, home address, phone number, or workplace.",
        howItWorks: "Attackers gather information from social media profiles, public records, data broker sites, and breached databases. They then publish it to harass, intimidate, or endanger the victim.",
        steps: [
            ThreatStep(number: 1, title: "Document Everything", description: "Screenshot all posts containing your information. Note URLs, usernames, timestamps, and platforms."),
            ThreatStep(number: 2, title: "Report to Platforms", description: "Report the doxxing content to every platform where it appears. Most platforms prohibit sharing private information."),
            ThreatStep(number: 3, title: "Secure Your Accounts", description: "Change passwords, enable 2FA, and set all social media to private. Google your name to find exposed information."),
            ThreatStep(number: 4, title: "Contact Authorities", description: "If accompanied by threats, contact police immediately. In many jurisdictions, doxxing with intent to harass is illegal."),
            ThreatStep(number: 5, title: "Remove from Data Brokers", description: "Opt out of data broker sites like Spokeo, WhitePages, and BeenVerified that may be sourcing your information."),
            ThreatStep(number: 6, title: "Consider Temporary Safety Measures", description: "If there are physical threats, alert trusted neighbors, change routines, and consider staying elsewhere temporarily.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "Platform Safety Teams", detail: "Report on each platform", icon: "flag.fill"),
            ThreatContact(name: "DeleteMe", detail: "joindeleteme.com", icon: "trash.fill")
        ],
        preventionTips: [
            "Minimize personal info shared publicly online",
            "Use different usernames across platforms",
            "Regularly opt out of data broker sites",
            "Use a PO Box instead of home address when possible"
        ]
    ),

    // MARK: - 28. Juice Jacking
    CyberThreat(
        title: "Juice Jacking",
        subtitle: "Malware via public USB charging",
        icon: "bolt.slash.fill",
        category: .mobile,
        severity: .medium,
        overview: "Juice jacking is a cyber attack where public USB charging ports or cables are modified to transfer data or install malware while your device charges.",
        howItWorks: "Compromised USB ports in airports, hotels, or cafes can access your phone's data or install malware through the data pins in the USB connection while you think you're just charging.",
        steps: [
            ThreatStep(number: 1, title: "Stop Charging", description: "If your phone displays an unusual prompt when plugged in (like 'Trust this computer?'), unplug immediately and tap 'Don't Trust'."),
            ThreatStep(number: 2, title: "Check for Unusual Activity", description: "Look for new apps you didn't install, changed settings, or unfamiliar processes running."),
            ThreatStep(number: 3, title: "Run a Security Scan", description: "Use your device's built-in security features or a trusted security app to scan for malware."),
            ThreatStep(number: 4, title: "Change Passwords", description: "If you suspect data was accessed, change passwords for accounts you were logged into during charging."),
            ThreatStep(number: 5, title: "Report the Location", description: "Notify the venue about the potentially compromised charging station to protect other users.")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled")
        ],
        preventionTips: [
            "Carry your own charger and cable",
            "Use a USB data blocker ('USB condom')",
            "Use AC outlets instead of USB ports",
            "Enable USB Restricted Mode on iPhone (auto-enabled)"
        ]
    ),

    // MARK: - 29. Social Media Impersonation
    CyberThreat(
        title: "Social Media Impersonation",
        subtitle: "Fake accounts pretending to be you",
        icon: "person.2.fill",
        category: .identity,
        severity: .high,
        overview: "Someone creates a social media account using your name, photos, and information to impersonate you. They use it to scam your friends, damage your reputation, or commit fraud.",
        howItWorks: "Impersonators copy your profile photos and info to create a convincing fake account. They then message your contacts with scam links, fake emergencies, or requests for money.",
        steps: [
            ThreatStep(number: 1, title: "Report the Fake Account", description: "Use the platform's 'Report Impersonation' feature. All major platforms have specific reporting for this."),
            ThreatStep(number: 2, title: "Warn Your Network", description: "Post on your real accounts alerting friends and followers about the fake account. Ask them not to engage with it."),
            ThreatStep(number: 3, title: "Document the Fake Profile", description: "Screenshot the fake account, all its posts, followers, and any messages it has sent."),
            ThreatStep(number: 4, title: "Verify Your Account", description: "If available, apply for account verification (blue checkmark) on platforms to distinguish your real profile."),
            ThreatStep(number: 5, title: "File a Police Report", description: "If the impersonation involves fraud or threats, file a report with local law enforcement."),
            ThreatStep(number: 6, title: "Monitor for New Fakes", description: "Set up Google Alerts for your name. Periodically search your name on social platforms to catch new impersonation attempts.")
        ],
        contacts: [
            ThreatContact(name: "Facebook/Instagram", detail: "Report impersonation form", icon: "person.crop.circle.badge.minus"),
            ThreatContact(name: "Twitter/X", detail: "Report impersonation", icon: "bubble.left.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Set social media profiles to private",
            "Watermark personal photos if shared publicly",
            "Use reverse image search to find misuse of your photos",
            "Enable login notifications on all accounts"
        ]
    ),

    // MARK: - 30. IoT Device Hacking
    CyberThreat(
        title: "IoT Device Hacking",
        subtitle: "Compromised smart home devices",
        icon: "house.fill",
        category: .network,
        severity: .high,
        overview: "Smart home devices (cameras, speakers, thermostats, locks) can be hacked to spy on you, join botnets, or serve as entry points to your home network.",
        howItWorks: "Many IoT devices ship with weak default passwords and rare security updates. Attackers exploit these to access cameras, microphones, or pivot to other devices on your network.",
        steps: [
            ThreatStep(number: 1, title: "Disconnect the Device", description: "Unplug or disconnect the compromised device from your network immediately."),
            ThreatStep(number: 2, title: "Change Router Password", description: "Change your Wi-Fi password and router admin credentials. This disconnects all potentially compromised devices."),
            ThreatStep(number: 3, title: "Factory Reset the Device", description: "Perform a factory reset on the compromised IoT device. Set it up fresh with a strong, unique password."),
            ThreatStep(number: 4, title: "Update Firmware", description: "Check for and install the latest firmware update for the device. Enable automatic updates if available."),
            ThreatStep(number: 5, title: "Segment Your Network", description: "Put IoT devices on a separate Wi-Fi network (guest network) from your computers and phones."),
            ThreatStep(number: 6, title: "Review All IoT Devices", description: "Audit all connected devices in your home. Change default passwords and disable features you don't use (like remote access).")
        ],
        contacts: [
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill"),
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled"),
            ThreatContact(name: "CISA", detail: "cisa.gov/iot", icon: "building.columns.fill")
        ],
        preventionTips: [
            "Always change default passwords on IoT devices",
            "Keep firmware updated on all devices",
            "Use a separate network for IoT devices",
            "Disable remote access features you don't need"
        ]
    ),

    // MARK: - 31. Fake Job Scams
    CyberThreat(
        title: "Fake Job Scams",
        subtitle: "Fraudulent job offers stealing money or data",
        icon: "doc.text.fill",
        category: .socialEng,
        severity: .high,
        overview: "Scammers post fake job listings or send unsolicited offers to collect personal information (SSN, bank details) or trick victims into paying for 'training,' 'equipment,' or 'background checks.'",
        howItWorks: "Attractive remote job offers with high pay and minimal requirements lure applicants. The 'employer' requests personal info for 'onboarding,' sends fake checks, or asks you to purchase equipment using their overpaid check.",
        steps: [
            ThreatStep(number: 1, title: "Stop All Communication", description: "If you realize it's a scam, stop responding. Don't cash any checks they sent — these are fraudulent."),
            ThreatStep(number: 2, title: "Don't Send Money Back", description: "If they overpaid via check, don't wire money back. The check will bounce and you'll lose the wired amount."),
            ThreatStep(number: 3, title: "Protect Your SSN", description: "If you shared your SSN, place a fraud alert and credit freeze immediately (see Identity Theft card)."),
            ThreatStep(number: 4, title: "Report the Listing", description: "Report the fake job to the job board (LinkedIn, Indeed, etc.) where you found it."),
            ThreatStep(number: 5, title: "File Reports", description: "Report to the FTC (reportfraud.ftc.gov) and your state attorney general's office."),
            ThreatStep(number: 6, title: "Alert Your Bank", description: "If you deposited a fake check, notify your bank immediately. You may be liable for the amount.")
        ],
        contacts: [
            ThreatContact(name: "FTC", detail: "reportfraud.ftc.gov", icon: "building.columns.fill"),
            ThreatContact(name: "Job Board Support", detail: "Report fake listing", icon: "flag.fill"),
            ThreatContact(name: "Emergency Services", detail: "911", icon: "phone.fill")
        ],
        preventionTips: [
            "Research the company independently before applying",
            "Legitimate employers never ask you to pay upfront",
            "Be wary of jobs with vague descriptions and high pay",
            "Never provide SSN until officially hired and verified"
        ]
    ),

    // MARK: - 32. Email Account Compromise
    CyberThreat(
        title: "Email Account Compromise",
        subtitle: "Hackers in your email account",
        icon: "envelope.open.fill",
        category: .identity,
        severity: .critical,
        overview: "When attackers gain access to your email, they can reset passwords for all your other accounts, read sensitive communications, and impersonate you to contacts.",
        howItWorks: "Through phishing, credential stuffing, or malware, attackers access your email. They may set up forwarding rules to monitor your mail while maintaining the appearance that nothing is wrong.",
        steps: [
            ThreatStep(number: 1, title: "Recover Your Account", description: "Use the email provider's recovery process immediately. Change your password to something completely new and complex."),
            ThreatStep(number: 2, title: "Enable 2FA", description: "Turn on two-factor authentication using an authenticator app (not SMS) as the first security measure."),
            ThreatStep(number: 3, title: "Check Forwarding Rules", description: "Go to email settings and remove any forwarding rules or connected accounts you didn't set up."),
            ThreatStep(number: 4, title: "Review Connected Apps", description: "Revoke access for any third-party apps or services you don't recognize in your email security settings."),
            ThreatStep(number: 5, title: "Sign Out All Sessions", description: "Use the 'Sign out of all other sessions' option to force disconnect the attacker."),
            ThreatStep(number: 6, title: "Change Linked Account Passwords", description: "Change passwords for all accounts that use this email for login or recovery. Start with banking and financial accounts."),
            ThreatStep(number: 7, title: "Warn Your Contacts", description: "Alert people in your contact list that your email was compromised and to be cautious of messages sent during the breach.")
        ],
        contacts: [
            ThreatContact(name: "Gmail Recovery", detail: "accounts.google.com/signin/recovery", icon: "envelope.fill"),
            ThreatContact(name: "Outlook Recovery", detail: "account.live.com/password/reset", icon: "envelope.fill"),
            ThreatContact(name: "FBI IC3", detail: "ic3.gov", icon: "shield.lefthalf.filled")
        ],
        preventionTips: [
            "Use a strong, unique password for your email",
            "Enable 2FA with an authenticator app",
            "Check login activity in your email settings regularly",
            "Be cautious of phishing emails targeting email credentials"
        ]
    )
]
