import SwiftUI

struct LoginView: View {
    @Environment(SessionService.self) private var session
    @State private var account = ""
    @State private var code = ""
    @State private var isSubmitting = false
    @State private var errorMessage: String?

    private let authService = AuthService()

    var body: some View {
        NavigationStack {
            Form {
                Section("登录") {
                    TextField("账号", text: $account)
                        .textContentType(.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .accessibilityIdentifier("login.account")
                    TextField("验证码", text: $code)
                        .textContentType(.oneTimeCode)
                        .keyboardType(.numberPad)
                        .accessibilityIdentifier("login.code")
                }

                if let errorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }

                Section {
                    Button {
                        Task { await submit() }
                    } label: {
                        HStack {
                            Spacer()
                            if isSubmitting {
                                ProgressView()
                            } else {
                                Text("登录")
                            }
                            Spacer()
                        }
                    }
                    .disabled(isSubmitting)
                    .accessibilityIdentifier("login.submit")
                }
            }
            .navigationTitle("示例登录")
        }
    }

    private func submit() async {
        isSubmitting = true
        errorMessage = nil
        defer { isSubmitting = false }

        do {
            let token = try await authService.login(account: account, code: code)
            let actorId = account.trimmingCharacters(in: .whitespacesAndNewlines)
            session.signIn(actorId: actorId, token: token)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
