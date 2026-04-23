import SwiftUI

struct ChangeMasterPasswordView: View {
    @ObservedObject var authVM: AuthViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmNew = ""
    @State private var errorMessage: String?
    @State private var successMessage: String?

    var body: some View {
        NavigationStack {
            ZStack {
                Color("bgSheet").ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Change Master Password")
                                .font(.heading3)
                                .foregroundColor(Color("accentBlue"))

                            Text("Enter your current password and create a new one.")
                                .font(.bodyRegular)
                                .foregroundColor(Color("textSecondary"))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)

                        VStack(spacing: 14) {
                            CyberTextField(
                                placeholder: "Current password",
                                text: $currentPassword,
                                isSecure: true,
                                font: .password
                            )

                            CyberTextField(
                                placeholder: "New password",
                                text: $newPassword,
                                isSecure: true,
                                font: .password
                            )

                            if !newPassword.isEmpty {
                                PasswordStrengthBar(strength: PasswordStrength.calculate(from: newPassword).strength)
                            }

                            CyberTextField(
                                placeholder: "Confirm new password",
                                text: $confirmNew,
                                isSecure: true,
                                font: .password
                            )

                            if !confirmNew.isEmpty && newPassword != confirmNew {
                                HStack(spacing: 6) {
                                    Image(systemName: "exclamationmark.circle.fill")
                                    Text("Passwords do not match")
                                }
                                .font(.captionRegular)
                                .foregroundColor(Color("breached"))
                            }
                        }

                        if let error = errorMessage {
                            Text(error)
                                .font(.captionRegular)
                                .foregroundColor(Color("breached"))
                        }

                        if let success = successMessage {
                            Text(success)
                                .font(.captionRegular)
                                .foregroundColor(Color("matrixGreen"))
                        }

                        CyberButton("Update Password", icon: "lock.rotation") {
                            changePassword()
                        }
                        .disabled(!canSubmit)
                        .opacity(canSubmit ? 1 : 0.5)
                    }
                    .padding(24)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(Color("textSecondary"))
                    }
                }
            }
        }
    }

    private var canSubmit: Bool {
        !currentPassword.isEmpty && !newPassword.isEmpty &&
        newPassword == confirmNew && newPassword.count >= 12
    }

    private func changePassword() {
        if authVM.changeMasterPassword(current: currentPassword, new: newPassword) {
            successMessage = "Master password updated successfully!"
            errorMessage = nil
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                dismiss()
            }
        } else {
            errorMessage = "Current password is incorrect"
            successMessage = nil
        }
    }
}
