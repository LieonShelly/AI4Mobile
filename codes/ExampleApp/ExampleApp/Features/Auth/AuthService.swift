import Foundation

enum AuthError: LocalizedError, Equatable {
    case emptyAccount
    case emptyCode

    var errorDescription: String? {
        switch self {
        case .emptyAccount: "请输入账号"
        case .emptyCode: "请输入验证码"
        }
    }
}

/// 登录服务示例。当前为 Mock：不访问网络，成功返回固定 token。
/// 接入真实接口时按契约 `BE-001` 替换请求与错误映射。
struct AuthService {
    func login(account: String, code: String) async throws -> String {
        let account = account.trimmingCharacters(in: .whitespacesAndNewlines)
        let code = code.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !account.isEmpty else { throw AuthError.emptyAccount }
        guard !code.isEmpty else { throw AuthError.emptyCode }

        // 模拟网络耗时，便于观察加载态。
        try await Task.sleep(for: .milliseconds(300))
        return "mock-token"
    }
}
