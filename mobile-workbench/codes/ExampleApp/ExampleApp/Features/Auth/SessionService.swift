import Observation

/// 登录态唯一真源。视图只读本对象，不各自持有 token。
@MainActor
@Observable
final class SessionService {
    private(set) var actorId: String?
    private(set) var token: String?

    var isLoggedIn: Bool {
        actorId != nil && token != nil
    }

    func signIn(actorId: String, token: String) {
        self.actorId = actorId
        self.token = token
    }

    func signOut() {
        actorId = nil
        token = nil
    }
}
