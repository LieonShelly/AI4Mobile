import SwiftUI

/// 首页占位。Task 9 替换为真实首页 Feature。
struct HomeView: View {
    @Environment(SessionService.self) private var session

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Text("首页")
                    .font(.largeTitle.bold())
                Text("待首页 Feature 实现")
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("首页")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("退出登录") {
                        session.signOut()
                    }
                }
            }
        }
    }
}
