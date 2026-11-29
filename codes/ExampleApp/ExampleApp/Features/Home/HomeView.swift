import SwiftUI

/// 登录后首页：标题、三张入口卡，点击 push 到占位目标页。
struct HomeView: View {
    @Environment(SessionService.self) private var session

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(HomeCopy.heroTitle)
                            .font(.largeTitle.bold())
                        Text(HomeCopy.heroSubtitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    VStack(spacing: 12) {
                        ForEach(HomeCopy.entries) { entry in
                            NavigationLink(value: entry) {
                                HomeEntryCard(entry: entry)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .navigationTitle(HomeCopy.title)
            .navigationDestination(for: HomeEntry.self) { entry in
                HomeDestinationView(entry: entry)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(HomeCopy.signOutTitle) {
                        session.signOut()
                    }
                }
            }
        }
    }
}

private struct HomeEntryCard: View {
    let entry: HomeEntry

    var body: some View {
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(accentGradient)
                .frame(width: 48, height: 48)
                .overlay {
                    Image(systemName: symbol)
                        .font(.title3)
                        .foregroundStyle(.white)
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.headline)
                Text(entry.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 8)

            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(16)
        .background(.background, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(.quaternary, lineWidth: 1)
        }
    }

    private var symbol: String {
        switch entry.id {
        case "calm": "wind"
        case "talk": "bubble.left"
        default: "figure.walk"
        }
    }

    private var accentGradient: LinearGradient {
        let colors: [Color] = switch entry.id {
        case "calm": [.teal, .mint]
        case "talk": [.indigo, .blue]
        default: [.orange, .pink]
        }
        return LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}

private struct HomeDestinationView: View {
    let entry: HomeEntry
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Text(entry.title)
                .font(.largeTitle.bold())
            Text(entry.destinationText)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button(HomeCopy.backTitle) {
                dismiss()
            }
            .buttonStyle(.bordered)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle(entry.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
