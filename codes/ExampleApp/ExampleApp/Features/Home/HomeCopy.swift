import Foundation

/// 首页入口配置。所有用户可见文案集中在此，视图不散落字面量。
struct HomeEntry: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let destinationText: String
}

/// 首页文案与入口清单。文案为通用表述，不含真实品牌或业务原话。
enum HomeCopy {
    static let title = "首页"
    static let heroTitle = "此刻，你想从哪里开始？"
    static let heroSubtitle = "选择一个入口，进入对应的占位目标页。"
    static let signOutTitle = "退出登录"
    static let backTitle = "返回"

    static let entries: [HomeEntry] = [
        HomeEntry(
            id: "calm",
            title: "舒缓",
            subtitle: "先让身体慢下来",
            destinationText: "这里是「舒缓」目标页，后续接入真实体验。"
        ),
        HomeEntry(
            id: "talk",
            title: "聊聊自己",
            subtitle: "把此刻的感受说出来",
            destinationText: "这里是「聊聊自己」目标页，后续接入真实对话。"
        ),
        HomeEntry(
            id: "task",
            title: "帮我应对",
            subtitle: "挑一件具体的事一起面对",
            destinationText: "这里是「帮我应对」目标页，后续接入真实行动闭环。"
        ),
    ]
}
