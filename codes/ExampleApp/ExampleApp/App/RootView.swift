import SwiftUI

/// 按登录态分流：已登录进首页，未登录进登录页。
struct RootView: View {
    @Environment(SessionService.self) private var session

    var body: some View {
        Group {
            if session.isLoggedIn {
                HomeView()
            } else {
                LoginView()
            }
        }
        .animation(.default, value: session.isLoggedIn)
    }
}
