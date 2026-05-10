// MyAppApp.swift (Final — all tabs wired up)
// Replace your existing MyAppApp.swift with this.
// Sets up the SwiftData container for WatchlistItem
// and launches TrainLandingView as the root.

import SwiftUI
import SwiftData

@main
struct MyAppApp: App {
    var body: some Scene {
        WindowGroup {
            TrainRootView()
                .modelContainer(for: WatchlistItem.self)
        }
    }
}

// MARK: - Root Tab View

struct TrainRootView: View {
    
    private let accent = Color("AccentColor")
    private let pageBg = Color("PageBgColor")

    @State private var selectedTab = 0

    var body: some View {
        ZStack(alignment: .bottom) {
            pageBg.ignoresSafeArea()

            // Tab content
            Group {
                switch selectedTab {
                case 0:
                    NavigationStack { TrainLandingView() }
                case 1:
                    NavigationStack { SearchView() }
                case 2:
                    NavigationStack { WatchlistView() }
                case 3:
                    NavigationStack { ProfileView() }
                default:
                    NavigationStack { TrainLandingView() }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            // Custom tab bar
            customTabBar
        }
        .preferredColorScheme(.dark)
    }

    private var customTabBar: some View {
        HStack(spacing: 0) {
            RootTabItem(icon: "house.fill",       label: "Home",
                        index: 0, selected: $selectedTab, Accent: accent)
            RootTabItem(icon: "magnifyingglass",  label: "Search",
                        index: 1, selected: $selectedTab, Accent: accent)
            RootTabItem(icon: "heart",            label: "Watchlist",
                        index: 2, selected: $selectedTab, Accent: accent)
            RootTabItem(icon: "person",           label: "Profile",
                        index: 3, selected: $selectedTab, Accent: accent)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color("BackgroundColor").opacity(0.97))
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color.white.opacity(0.07))
                .frame(height: 0.5)
        }
    }
}

// MARK: - Root Tab Item

struct RootTabItem: View {
    let icon: String
    let label: String
    let index: Int
    @Binding var selected: Int
    let Accent: Color

    var isActive: Bool { selected == index }

    var body: some View {
        Button {
            selected = index
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundStyle(isActive ? Accent : .white.opacity(0.3))
                Text(label)
                    .font(.system(size: 9, weight: .medium))
                    .foregroundStyle(isActive ? Accent : .white.opacity(0.3))
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}
