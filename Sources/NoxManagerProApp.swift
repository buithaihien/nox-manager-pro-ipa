import SwiftUI
import UniformTypeIdentifiers

// NOX MANAGER PRO (Luxury Obsidian Gold) — iOS SwiftUI Full Application
@main
struct NoxManagerProApp: App {
    @StateObject private var store = NoxManagerProStore()

    var body: some Scene {
        WindowGroup {
            NoxRootView()
                .environmentObject(store)
                .preferredColorScheme(.dark)
        }
    }
}

struct NoxPatchItem: Identifiable, Hashable {
    let id: UUID
    var name: String
    var bundleId: String
    var destPath: String
    var authorNote: String
    var sizeLabel: String
    var workspaceItems: Int
    var fileCount: Int
    var folderCount: Int
    var privacyLabel: String
    var hasPassword: Bool
    var enabled: Bool
}

struct NoxRepoSource: Identifiable, Hashable {
    let id: UUID
    var name: String
    var url: String
    var defaultDest: String
    var enabled: Bool
    var packagesCount: Int
    var lastSync: String
}

struct NoxMarketPackage: Identifiable, Hashable {
    let id: UUID
    var sourceId: UUID
    var sourceName: String
    var name: String
    var version: String
    var sizeLabel: String
    var bundleId: String
    var destPath: String
    var summary: String
}

struct NoxInstalledApp: Identifiable, Hashable {
    let id: UUID
    var name: String
    var bundleId: String
    var destPath: String
    var filesCount: Int
    var foldersCount: Int
}

struct NoxBackupSnapshot: Identifiable, Hashable {
    let id: UUID
    var title: String
    var detail: String
    var timestamp: String
}

struct NoxCleanupAppItem: Identifiable, Hashable {
    let id: UUID
    var appName: String
    var bundleId: String
    var cachePath: String
    var sizeMb: Int
    var selected: Bool
    var cleaned: Bool
}

enum NoxAppTab: String, CaseIterable {
    case features = "Tính năng"
    case files = "Tệp"
    case search = "Tìm kiếm"
    case cleanup = "Dọn dẹp"
    case backups = "Sao lưu"
}

enum NoxSubRoute: Equatable {
    case none
    case patchList
    case patchDetail(UUID)
    case repoMarket
    case repoSources
    case settings
}

@MainActor
final class NoxManagerProStore: ObservableObject {
    @Published var patches: [NoxPatchItem] = []
    @Published var repoSources: [NoxRepoSource]
    @Published var marketPackages: [NoxMarketPackage]
    @Published var installedApps: [NoxInstalledApp]
    @Published var backups: [NoxBackupSnapshot]
    @Published var cleanupItems: [NoxCleanupAppItem]

    @Published var selectedTab: NoxAppTab = .features
    @Published var subRoute: NoxSubRoute = .none

    @Published var featureQuery: String = ""
    @Published var patchQuery: String = ""
    @Published var appQuery: String = ""
    @Published var cleanupQuery: String = ""
    @Published var marketQuery: String = ""

    @Published var sortAppsAscending: Bool = true
    @Published var autoBackupBeforePatch: Bool = true
    @Published var languageLabel: String = "Tiếng Việt"
    @Published var reclaimedGb: Double = 0.0
    @Published var toastMessage: String? = nil

    @Published var draftBundleId: String = "com.garena.ffvn"
    @Published var draftDestPath: String = "/var/mobile/Containers/Data/Application/FreeFire/Documents/"

    init() {
        let r1 = UUID()
        let r2 = UUID()
        let r3 = UUID()

        self.repoSources = [
            NoxRepoSource(id: r1, name: "NOX Official Repo", url: "https://noxking.scaninfo.vn/repo/", defaultDest: "/var/mobile/Containers/Data/Application/FreeFire/Documents/", enabled: true, packagesCount: 3, lastSync: "Vừa cập nhật"),
            NoxRepoSource(id: r2, name: "BuiThaiHien Gold Archive", url: "https://github.com/buithaihien/nox-gold-repo", defaultDest: "/var/mobile/NOX_KING/Modules/", enabled: true, packagesCount: 2, lastSync: "Hôm nay · 16:45"),
            NoxRepoSource(id: r3, name: "Sandbox Tweaks & Plist", url: "https://repo.noxmanager.vn/sandbox-v27", defaultDest: "/var/mobile/Containers/Data/Application/TikTok/Documents/", enabled: true, packagesCount: 2, lastSync: "Hôm qua · 22:10")
        ]

        self.marketPackages = [
            NoxMarketPackage(id: UUID(), sourceId: r1, sourceName: "NOX Official Repo", name: "AimAssist_v2.7.noxking", version: "v2.7.0", sizeLabel: "54 KB", bundleId: "com.garena.ffvn", destPath: "/var/mobile/Containers/Data/Application/FreeFire/Documents/", summary: "Tối ưu cấu hình tâm ngắm & workspace 6 thư mục cho Free Fire."),
            NoxMarketPackage(id: UUID(), sourceId: r1, sourceName: "NOX Official Repo", name: "SmoothCamera_FFVN.noxking", version: "v2.4.2", sizeLabel: "38 KB", bundleId: "com.garena.ffvn", destPath: "/var/mobile/Containers/Data/Application/FreeFire/Documents/", summary: "Cân bằng khung hình và độ mượt chuyển góc nhìn."),
            NoxMarketPackage(id: UUID(), sourceId: r1, sourceName: "NOX Official Repo", name: "TouchResponse_Pro.noxking", version: "v1.9.0", sizeLabel: "16 KB", bundleId: "com.garena.ffvn", destPath: "/var/mobile/Containers/Data/Application/FreeFire/Library/Preferences/", summary: "File cấu hình phản hồi cảm ứng chuẩn xác."),
            NoxMarketPackage(id: UUID(), sourceId: r2, sourceName: "BuiThaiHien Gold Archive", name: "ObsidianGold_Preset.noxking", version: "v2.7.1", sizeLabel: "72 KB", bundleId: "com.garena.ffvn", destPath: "/var/mobile/NOX_KING/Modules/", summary: "Gói cấu hình chuẩn do Bui Thai Hien phát hành."),
            NoxMarketPackage(id: UUID(), sourceId: r2, sourceName: "BuiThaiHien Gold Archive", name: "KernelTrace_Cleaner.noxking", version: "v1.4.0", sizeLabel: "118 KB", bundleId: "com.apple.mobilesafari", destPath: "/var/mobile/NOX_KING/Modules/", summary: "Tiện ích dọn dẹp tệp trace & cache thừa."),
            NoxMarketPackage(id: UUID(), sourceId: r3, sourceName: "Sandbox Tweaks & Plist", name: "TikTok_CacheGuard.noxking", version: "v1.2.5", sizeLabel: "22 KB", bundleId: "com.zhiliaoapp.musically", destPath: "/var/mobile/Containers/Data/Application/TikTok/Documents/", summary: "Giới hạn bộ nhớ đệm video tạm trên TikTok."),
            NoxMarketPackage(id: UUID(), sourceId: r3, sourceName: "Sandbox Tweaks & Plist", name: "LowPing_Route.noxking", version: "v2.0.1", sizeLabel: "14 KB", bundleId: "com.cloudflare.1dot1dot1dot1", destPath: "/var/mobile/Containers/Data/Application/1dot1dot1dot1/Library/", summary: "Cấu hình định tuyến kết nối ổn định.")
        ]

        self.installedApps = [
            NoxInstalledApp(id: UUID(), name: "Free Fire", bundleId: "com.garena.ffvn", destPath: "/var/mobile/Containers/Data/Application/FreeFire/Documents/", filesCount: 1, foldersCount: 6),
            NoxInstalledApp(id: UUID(), name: "1.1.1.1", bundleId: "com.cloudflare.1dot1dot1dot1", destPath: "/var/mobile/Containers/Data/Application/1dot1dot1dot1/Documents/", filesCount: 2, foldersCount: 3),
            NoxInstalledApp(id: UUID(), name: "AAUIViewService", bundleId: "com.apple.AAUIViewService", destPath: "/var/mobile/Containers/Data/Application/AAUIViewService/Library/", filesCount: 0, foldersCount: 2),
            NoxInstalledApp(id: UUID(), name: "Accessibility Reader", bundleId: "com.apple.accessibility.AccessibilityReader", destPath: "/var/mobile/Containers/Data/Application/AccessibilityReader/Documents/", filesCount: 1, foldersCount: 2),
            NoxInstalledApp(id: UUID(), name: "TikTok", bundleId: "com.zhiliaoapp.musically", destPath: "/var/mobile/Containers/Data/Application/TikTok/Documents/", filesCount: 4, foldersCount: 7),
            NoxInstalledApp(id: UUID(), name: "Safari", bundleId: "com.apple.mobilesafari", destPath: "/var/mobile/Containers/Data/Application/MobileSafari/Library/Caches/", filesCount: 3, foldersCount: 5)
        ]

        self.backups = [
            NoxBackupSnapshot(id: UUID(), title: "Snapshot_Clean_v2.7.tar", detail: "Bản gốc trước khi áp dụng Patch · 42 MB", timestamp: "Hôm nay · 16:10"),
            NoxBackupSnapshot(id: UUID(), title: "FFVN_Workspace_Backup.noxking", detail: "Sao lưu thư mục đích game · 18.4 MB", timestamp: "Hôm qua · 21:40")
        ]

        self.cleanupItems = [
            NoxCleanupAppItem(id: UUID(), appName: "Free Fire", bundleId: "com.garena.ffvn", cachePath: "/Containers/Data/Application/ffvn/Library/Caches/UnityShaderCache", sizeMb: 1180, selected: false, cleaned: false),
            NoxCleanupAppItem(id: UUID(), appName: "TikTok", bundleId: "com.zhiliaoapp.musically", cachePath: "/Containers/Data/Application/musically/Library/Caches/FeedVideo", sizeMb: 1640, selected: false, cleaned: false),
            NoxCleanupAppItem(id: UUID(), appName: "YouTube", bundleId: "com.google.ios.youtube", cachePath: "/Containers/Data/Application/youtube/Library/Caches/ExoPlayer", sizeMb: 620, selected: false, cleaned: false),
            NoxCleanupAppItem(id: UUID(), appName: "Facebook", bundleId: "com.facebook.Facebook", cachePath: "/Containers/Data/Application/Facebook/Library/Caches/MediaCache", sizeMb: 490, selected: false, cleaned: false),
            NoxCleanupAppItem(id: UUID(), appName: "Zalo", bundleId: "com.zing.zalo", cachePath: "/Containers/Data/Application/zalo/Library/Caches/Thumbnails", sizeMb: 310, selected: false, cleaned: false),
            NoxCleanupAppItem(id: UUID(), appName: "Safari", bundleId: "com.apple.mobilesafari", cachePath: "/Containers/Data/Application/MobileSafari/Library/Caches/WebKit", sizeMb: 510, selected: false, cleaned: false),
            NoxCleanupAppItem(id: UUID(), appName: "NOX MANAGER PRO", bundleId: "vn.noxmanager.pro", cachePath: "/var/mobile/NOX_KING/Tmp/Logs", sizeMb: 145, selected: false, cleaned: false)
        ]
    }

    var activePatchCount: Int { patches.filter(\.enabled).count }
    var usedStorageGb: Double { max(80.0, 128.4 - reclaimedGb) }
    var availableStorageGb: Double { min(431.6, 383.6 + reclaimedGb) }

    func notify(_ msg: String) { toastMessage = msg }

    func createPatch(name: String, author: String, bundleId: String, destPath: String, password: String, isPrivate: Bool) {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else {
            notify("Vui lòng nhập Tên dự án patch.")
            return
        }
        if isPrivate && password.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            notify("Patch riêng tư bắt buộc phải có mật khẩu.")
            return
        }
        let base = trimmedName.replacingOccurrences(of: #"\.(nox|5013|dylib|plist|cfg|noxking)$"#, with: "", options: .regularExpression)
        let finalName = "\(base).noxking"
        let cleanBundle = bundleId.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "com.example.app" : bundleId.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanDest = destPath.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "/var/mobile/Containers/Data/Application/FreeFire/Documents/" : destPath.trimmingCharacters(in: .whitespacesAndNewlines)

        patches.insert(
            NoxPatchItem(
                id: UUID(),
                name: finalName,
                bundleId: cleanBundle,
                destPath: cleanDest,
                authorNote: author.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Patch do người dùng tạo" : "Tác giả: \(author)",
                sizeLabel: "46 KB",
                workspaceItems: 6,
                fileCount: 1,
                folderCount: 6,
                privacyLabel: isPrivate ? "Riêng tư · Khoá mã" : "Công khai",
                hasPassword: !password.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                enabled: false
            ),
            at: 0
        )
        notify("Đã tạo patch \(finalName) cho \(cleanBundle).")
    }

    func importFile(url: URL) {
        let hasAccess = url.startAccessingSecurityScopedResource()
        defer { if hasAccess { url.stopAccessingSecurityScopedResource() } }
        let fileSizeBytes = (try? FileManager.default.attributesOfItem(atPath: url.path)[.size] as? Int) ?? 48_000
        let kb = max(4, fileSizeBytes / 1024)
        let sizeStr = kb >= 1024 ? String(format: "%.2f MB", Double(kb) / 1024.0) : "\(kb) KB"
        let base = url.deletingPathExtension().lastPathComponent
        let finalName = "\(base).noxking"

        patches.insert(
            NoxPatchItem(
                id: UUID(),
                name: finalName,
                bundleId: draftBundleId,
                destPath: draftDestPath,
                authorNote: "Nhập từ tệp · \(sizeStr)",
                sizeLabel: sizeStr,
                workspaceItems: 6,
                fileCount: 1,
                folderCount: 6,
                privacyLabel: "Công khai",
                hasPassword: false,
                enabled: false
            ),
            at: 0
        )
        notify("Đã nhập \(finalName) (\(sizeStr)).")
    }

    func togglePatch(id: UUID) {
        guard let idx = patches.firstIndex(where: { $0.id == id }) else { return }
        if autoBackupBeforePatch && !patches[idx].enabled {
            backups.insert(
                NoxBackupSnapshot(id: UUID(), title: "AutoBackup_\(patches[idx].name).tar", detail: "Sao lưu tự động trước khi áp dụng · \(patches[idx].bundleId)", timestamp: "Vừa xong"),
                at: 0
            )
        }
        patches[idx].enabled.toggle()
        notify("\(patches[idx].enabled ? "Đã áp dụng" : "Đã tắt") patch: \(patches[idx].name)")
    }

    func updatePatchDest(id: UUID, newDest: String) {
        guard let idx = patches.firstIndex(where: { $0.id == id }) else { return }
        let clean = newDest.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return }
        patches[idx].destPath = clean
        notify("Đã cập nhật đích: \(clean)")
    }

    func deletePatch(id: UUID) {
        guard let idx = patches.firstIndex(where: { $0.id == id }) else { return }
        let removed = patches.remove(at: idx)
        if case .patchDetail(let detailId) = subRoute, detailId == id {
            subRoute = .patchList
        }
        notify("Đã xoá patch: \(removed.name)")
    }

    func addRepoSource(name: String, url: String, defaultDest: String) {
        let cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanUrl = url.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanName.isEmpty, !cleanUrl.isEmpty else {
            notify("Vui lòng nhập đầy đủ Tên nguồn và URL.")
            return
        }
        let cleanDest = defaultDest.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "/var/mobile/NOX_KING/Modules/" : defaultDest.trimmingCharacters(in: .whitespacesAndNewlines)
        let repoId = UUID()
        repoSources.insert(NoxRepoSource(id: repoId, name: cleanName, url: cleanUrl, defaultDest: cleanDest, enabled: true, packagesCount: 1, lastSync: "Vừa thêm"), at: 0)
        marketPackages.insert(NoxMarketPackage(id: UUID(), sourceId: repoId, sourceName: cleanName, name: "\(cleanName.replacingOccurrences(of: " ", with: "_"))_Pack.noxking", version: "v1.0.0", sizeLabel: "48 KB", bundleId: draftBundleId, destPath: cleanDest, summary: "Gói đồng bộ từ \(cleanUrl)"), at: 0)
        notify("Đã thêm nguồn \(cleanName).")
    }

    func installMarketPackage(_ pkg: NoxMarketPackage) {
        if let idx = patches.firstIndex(where: { $0.name == pkg.name }) {
            patches[idx].destPath = pkg.destPath
            patches[idx].bundleId = pkg.bundleId
            patches[idx].sizeLabel = pkg.sizeLabel
            patches[idx].authorNote = "\(pkg.sourceName) · \(pkg.version)"
            notify("Đã cập nhật \(pkg.name) vào Dự án bản vá.")
        } else {
            patches.insert(NoxPatchItem(id: UUID(), name: pkg.name, bundleId: pkg.bundleId, destPath: pkg.destPath, authorNote: "\(pkg.sourceName) · \(pkg.version)", sizeLabel: pkg.sizeLabel, workspaceItems: 6, fileCount: 1, folderCount: 6, privacyLabel: "Công khai", hasPassword: false, enabled: false), at: 0)
            notify("Đã cài \(pkg.name) vào Dự án bản vá.")
        }
    }

    func cleanSelectedApps() {
        let targets = cleanupItems.indices.filter { !cleanupItems[$0].cleaned && cleanupItems[$0].selected && cleanupItems[$0].sizeMb > 0 }
        guard !targets.isEmpty else {
            notify("Vui lòng chọn ít nhất một ứng dụng có dữ liệu tạm.")
            return
        }
        let totalMb = targets.reduce(0) { $0 + cleanupItems[$1].sizeMb }
        let freedGb = Double(totalMb) / 1024.0
        reclaimedGb += freedGb
        for idx in targets {
            cleanupItems[idx].cleaned = true
            cleanupItems[idx].selected = false
            cleanupItems[idx].sizeMb = 0
        }
        notify(String(format: "Đã dọn sạch %d app (+%.2f GB).", targets.count, freedGb))
    }

    func cleanSingleApp(id: UUID) {
        guard let idx = cleanupItems.firstIndex(where: { $0.id == id }), !cleanupItems[idx].cleaned, cleanupItems[idx].sizeMb > 0 else { return }
        let freedGb = Double(cleanupItems[idx].sizeMb) / 1024.0
        reclaimedGb += freedGb
        let appName = cleanupItems[idx].appName
        cleanupItems[idx].cleaned = true
        cleanupItems[idx].selected = false
        cleanupItems[idx].sizeMb = 0
        notify(String(format: "Đã dọn %@ (+%.2f GB).", appName, freedGb))
    }
}

enum NoxGoldPalette {
    static let bgObsidian = Color(red: 0.04, green: 0.035, blue: 0.025)
    static let cardObsidian = Color(red: 0.11, green: 0.095, blue: 0.072)
    static let deepSurface = Color(red: 0.07, green: 0.06, blue: 0.045)
    static let gold24k = Color(red: 0.95, green: 0.82, blue: 0.48)
    static let goldMuted = Color(red: 0.79, green: 0.70, blue: 0.51)
    static let textMuted = Color(red: 0.62, green: 0.57, blue: 0.48)
}

struct NoxGoldCard<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }
    var body: some View {
        content
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(NoxGoldPalette.cardObsidian)
                    .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(NoxGoldPalette.gold24k.opacity(0.28), lineWidth: 1))
            )
    }
}

struct NoxRootView: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        ZStack(alignment: .bottom) {
            NoxGoldPalette.bgObsidian.ignoresSafeArea()

            VStack(spacing: 0) {
                if let msg = store.toastMessage {
                    HStack(spacing: 8) {
                        Circle().fill(NoxGoldPalette.gold24k).frame(width: 7, height: 7)
                        Text(msg).font(.caption.weight(.semibold)).foregroundStyle(NoxGoldPalette.gold24k).lineLimit(1)
                        Spacer()
                        Button("Đóng") { store.toastMessage = nil }.font(.caption2.weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(NoxGoldPalette.cardObsidian, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(NoxGoldPalette.gold24k.opacity(0.45), lineWidth: 1))
                    .padding(.horizontal, 16)
                    .padding(.top, 6)
                }

                ScrollView {
                    VStack(spacing: 14) {
                        switch store.subRoute {
                        case .patchList:
                            NoxPatchListView()
                        case .patchDetail(let patchId):
                            NoxPatchDetailView(patchId: patchId)
                        case .repoMarket:
                            NoxRepoMarketView()
                        case .repoSources:
                            NoxRepoSourcesView()
                        case .settings:
                            NoxSettingsView()
                        case .none:
                            switch store.selectedTab {
                            case .features, .search:
                                NoxFeaturesHomeView()
                            case .files:
                                NoxAppsBrowserView()
                            case .cleanup:
                                NoxCleanupView()
                            case .backups:
                                NoxBackupsView()
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 104)
                }
            }

            NoxBottomDock()
        }
    }
}

struct NoxBottomDock: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        HStack(spacing: 0) {
            ForEach(NoxAppTab.allCases, id: \.self) { tab in
                let isSelected = (store.subRoute == .none && store.selectedTab == tab)
                Button {
                    store.subRoute = .none
                    store.selectedTab = tab
                } label: {
                    VStack(spacing: 3) {
                        Image(systemName: iconName(for: tab)).font(.system(size: 15, weight: .bold))
                        Text(tab.rawValue).font(.system(size: 10, weight: isSelected ? .heavy : .semibold)).lineLimit(1)
                    }
                    .foregroundStyle(isSelected ? NoxGoldPalette.gold24k : NoxGoldPalette.textMuted)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(NoxGoldPalette.cardObsidian.opacity(0.96))
                .overlay(RoundedRectangle(cornerRadius: 28, style: .continuous).stroke(NoxGoldPalette.gold24k.opacity(0.28), lineWidth: 1))
        )
        .padding(.horizontal, 14)
        .padding(.bottom, 10)
    }

    private func iconName(for tab: NoxAppTab) -> String {
        switch tab {
        case .features: return "square.grid.2x2.fill"
        case .files: return "folder.fill"
        case .search: return "magnifyingglass"
        case .cleanup: return "sparkles"
        case .backups: return "clock.arrow.circlepath"
        }
    }
}

struct NoxFeaturesHomeView: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        HStack {
            HStack(spacing: 10) {
                Image(systemName: "crown.fill")
                    .foregroundStyle(NoxGoldPalette.gold24k)
                    .padding(10)
                    .background(NoxGoldPalette.cardObsidian, in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 2) {
                    Text(store.selectedTab == .search ? "Tìm kiếm" : "Tính năng").font(.title3.weight(.black)).foregroundStyle(.white)
                    Text("NOX MANAGER PRO · GOLD").font(.system(size: 10, weight: .bold)).foregroundStyle(NoxGoldPalette.goldMuted)
                }
            }
            Spacer()
            Button { store.subRoute = .settings } label: {
                Image(systemName: "gearshape.fill").foregroundStyle(NoxGoldPalette.gold24k).padding(10).background(NoxGoldPalette.cardObsidian, in: Circle())
            }
        }

        TextField("Tìm tính năng, bản vá hoặc đường dẫn đích...", text: $store.featureQuery)
            .textFieldStyle(.plain).font(.caption).foregroundStyle(.white)
            .padding(12).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(NoxGoldPalette.gold24k.opacity(0.25), lineWidth: 1))

        NoxGoldCard {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("STORAGE").font(.system(size: 10, weight: .bold)).foregroundStyle(NoxGoldPalette.goldMuted)
                    Spacer()
                    Text("\(store.activePatchCount) patch active").font(.caption2.monospaced().weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                }
                Text(String(format: "%.1f GB of 512 GB Used", store.usedStorageGb)).font(.headline.weight(.black)).foregroundStyle(.white)
                ProgressView(value: min(1.0, store.usedStorageGb / 512.0)).tint(NoxGoldPalette.gold24k)
                Text(String(format: "%.1f GB Available", store.availableStorageGb)).font(.caption2).foregroundStyle(NoxGoldPalette.textMuted)
            }
            .padding(16)
        }

        groupHeader("Ứng dụng và bản vá", count: "3")
        featureRow(icon: "square.3.layers.3d.down.right", title: "Dự án bản vá", subtitle: "Tạo, nhập và áp dụng bản vá .noxking") { store.subRoute = .patchList }
        featureRow(icon: "sparkles", title: "Chợ nguồn", subtitle: "Duyệt gói mới và cập nhật") { store.subRoute = .repoMarket }
        featureRow(icon: "shippingbox.fill", title: "Nguồn gói", subtitle: "Quản lý nguồn gói") { store.subRoute = .repoSources }

        groupHeader("Dữ liệu và công cụ", count: "4")
        featureRow(icon: "externaldrive.fill", title: "Trung tâm sao lưu", subtitle: "Bản gốc, sao lưu tự động và khôi phục") { store.selectedTab = .backups }
        featureRow(icon: "doc.badge.arrow.up", title: "Sao lưu dữ liệu ứng dụng", subtitle: "Đóng gói dữ liệu game/ứng dụng, khôi phục xuyên cài lại") { store.selectedTab = .backups }
        featureRow(icon: "square.grid.2x2.fill", title: "Thay thế tệp tuỳ ý", subtitle: "Chọn ứng dụng → duyệt → sao lưu tuỳ chọn → thay, khôi phục được") { store.selectedTab = .files }
        featureRow(icon: "arrow.left.arrow.right", title: "Di chuyển dữ liệu", subtitle: "Thay thế / gộp / trao đổi thư mục giữa hai ứng dụng") { store.selectedTab = .files }
    }

    private func groupHeader(_ title: String, count: String) -> some View {
        HStack {
            Rectangle().fill(NoxGoldPalette.gold24k).frame(width: 3, height: 14).cornerRadius(2)
            Text(title).font(.caption.weight(.heavy)).foregroundStyle(.white)
            Spacer()
            Text(count).font(.caption2.monospaced().weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                .padding(.horizontal, 8).padding(.vertical, 2).background(NoxGoldPalette.cardObsidian, in: Capsule())
        }
        .padding(.top, 4)
    }

    private func featureRow(icon: String, title: String, subtitle: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            NoxGoldCard {
                HStack(spacing: 12) {
                    Image(systemName: icon).foregroundStyle(NoxGoldPalette.gold24k)
                        .frame(width: 40, height: 40).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                        Text(subtitle).font(.caption2).foregroundStyle(NoxGoldPalette.textMuted).lineLimit(2)
                    }
                    Spacer()
                    Image(systemName: "chevron.right").font(.caption).foregroundStyle(NoxGoldPalette.textMuted)
                }
                .padding(14)
            }
        }
        .buttonStyle(.plain)
    }
}

struct NoxPatchListView: View {
    @EnvironmentObject var store: NoxManagerProStore
    @State private var showCreateForm = false
    @State private var showFileImporter = false
    @State private var projectName = ""
    @State private var authorName = ""
    @State private var bundleId = "com.garena.ffvn"
    @State private var destPath = "/var/mobile/Containers/Data/Application/FreeFire/Documents/"
    @State private var password = ""
    @State private var isPrivate = false

    var body: some View {
        HStack {
            Button { store.subRoute = .none } label: {
                Image(systemName: "chevron.left").foregroundStyle(.white)
                    .frame(width: 38, height: 38).background(NoxGoldPalette.cardObsidian, in: Circle())
            }
            Spacer()
            Text("Đã cài").font(.headline.weight(.black)).foregroundStyle(.white)
            Spacer()
            HStack(spacing: 10) {
                Button {
                    bundleId = store.draftBundleId
                    destPath = store.draftDestPath
                    showCreateForm.toggle()
                } label: { Image(systemName: "plus").foregroundStyle(NoxGoldPalette.gold24k).font(.body.weight(.bold)) }
                Button { showFileImporter = true } label: { Image(systemName: "doc.badge.plus").foregroundStyle(NoxGoldPalette.gold24k).font(.body.weight(.bold)) }
                Button { store.subRoute = .settings } label: { Image(systemName: "gearshape.fill").foregroundStyle(NoxGoldPalette.gold24k).font(.body.weight(.bold)) }
            }
            .padding(.horizontal, 12).padding(.vertical, 8).background(NoxGoldPalette.cardObsidian, in: Capsule())
        }
        .fileImporter(isPresented: $showFileImporter, allowedContentTypes: [.data, .item], allowsMultipleSelection: false) { result in
            if case .success(let urls) = result, let first = urls.first {
                store.importFile(url: first)
            }
        }

        if showCreateForm {
            NoxGoldCard {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Button("Hủy") { showCreateForm = false }.font(.caption.weight(.bold)).foregroundStyle(NoxGoldPalette.goldMuted)
                        Spacer()
                        Text("Tạo patch").font(.subheadline.weight(.black)).foregroundStyle(.white)
                        Spacer()
                        Button("Xong") {
                            store.createPatch(name: projectName, author: authorName, bundleId: bundleId, destPath: destPath, password: password, isPrivate: isPrivate)
                            projectName = ""; authorName = ""; password = ""; isPrivate = false; showCreateForm = false
                        }
                        .font(.caption.weight(.black)).foregroundStyle(NoxGoldPalette.gold24k)
                    }
                    TextField("Tên dự án", text: $projectName).textFieldStyle(.plain).font(.caption).foregroundStyle(.white).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                    TextField("Tác giả (không bắt buộc)", text: $authorName).textFieldStyle(.plain).font(.caption).foregroundStyle(.white).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                    TextField("Bundle đích (com.example.app)", text: $bundleId).textFieldStyle(.plain).font(.caption.monospaced()).foregroundStyle(.white).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                    TextField("Đường dẫn đích", text: $destPath).textFieldStyle(.plain).font(.caption.monospaced()).foregroundStyle(NoxGoldPalette.gold24k).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                    SecureField("Mật khẩu không bắt buộc", text: $password).textFieldStyle(.plain).font(.caption).foregroundStyle(.white).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                    Toggle("Patch riêng tư", isOn: $isPrivate).font(.caption.weight(.bold)).foregroundStyle(.white).tint(NoxGoldPalette.gold24k)
                }
                .padding(14)
            }
        }

        if store.patches.isEmpty {
            NoxGoldCard {
                VStack(spacing: 10) {
                    Image(systemName: "plus.circle.dashed").font(.title).foregroundStyle(NoxGoldPalette.gold24k)
                    Text("Chưa có Patch nào trong workspace").font(.subheadline.weight(.bold)).foregroundStyle(.white)
                    Text("Bấm + để tạo patch mới kèm đường dẫn đích hoặc chọn tệp .noxking từ máy.").font(.caption2).foregroundStyle(NoxGoldPalette.textMuted).multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity).padding(24)
            }
        } else {
            ForEach(store.patches) { item in
                NoxGoldCard {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Button { store.subRoute = .patchDetail(item.id) } label: {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.name).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                                    Text("Patch · .NOXKING · \(item.workspaceItems) mục trong workspace").font(.caption2).foregroundStyle(NoxGoldPalette.gold24k)
                                }
                            }
                            .buttonStyle(.plain)
                            Spacer()
                            Button(item.enabled ? "ACTIVE" : "RAW") { store.togglePatch(id: item.id) }
                                .font(.caption2.monospaced().weight(.black)).padding(.horizontal, 10).padding(.vertical, 5)
                                .background(item.enabled ? NoxGoldPalette.gold24k : NoxGoldPalette.deepSurface, in: Capsule())
                                .foregroundStyle(item.enabled ? .black : NoxGoldPalette.textMuted)
                        }
                        HStack {
                            Text("Đích: \(item.destPath)").font(.system(size: 10, design: .monospaced)).foregroundStyle(NoxGoldPalette.goldMuted).lineLimit(1)
                            Spacer()
                            Button("Xoá", role: .destructive) { store.deletePatch(id: item.id) }.font(.caption2.weight(.bold))
                        }
                    }
                    .padding(14)
                }
            }
        }
    }
}

struct NoxPatchDetailView: View {
    @EnvironmentObject var store: NoxManagerProStore
    let patchId: UUID
    @State private var editedDest: String = ""

    var body: some View {
        if let item = store.patches.first(where: { $0.id == patchId }) {
            HStack {
                Button { store.subRoute = .patchList } label: {
                    Image(systemName: "chevron.left").foregroundStyle(.white).frame(width: 38, height: 38).background(NoxGoldPalette.cardObsidian, in: Circle())
                }
                Spacer()
                Text(item.name).font(.headline.weight(.black)).foregroundStyle(.white).lineLimit(1)
                Spacer()
                Color.clear.frame(width: 38, height: 38)
            }
            NoxGoldCard {
                VStack(spacing: 8) {
                    row("Quyền riêng tư", item.privacyLabel)
                    row("Tệp", "\(item.fileCount)")
                    row("Thư mục", "\(item.folderCount)")
                    row("Dung lượng patch", item.sizeLabel)
                }
                .padding(14)
            }
            NoxGoldCard {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Workspace · \(item.bundleId)").font(.caption.monospaced().weight(.bold)).foregroundStyle(.white)
                    TextField("Đường dẫn đích", text: $editedDest).textFieldStyle(.plain).font(.caption.monospaced()).foregroundStyle(NoxGoldPalette.gold24k).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 10)).onAppear { editedDest = item.destPath }
                    Button("Lưu đường dẫn đích") { store.updatePatchDest(id: item.id, newDest: editedDest) }.font(.caption.weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                }
                .padding(14)
            }
            NoxGoldCard {
                VStack(spacing: 10) {
                    Button(item.enabled ? "✓ Đang áp dụng patch (Nhấn để tắt)" : "✓ Áp dụng patch") { store.togglePatch(id: item.id) }
                        .font(.subheadline.weight(.black)).foregroundStyle(NoxGoldPalette.gold24k).frame(maxWidth: .infinity, alignment: .leading)
                    Divider()
                    Button("↥ Xuất .noxking") { store.notify("Đã xuất gói \(item.name).") }
                        .font(.subheadline.weight(.bold)).foregroundStyle(.white).frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(14)
            }
        }
    }

    private func row(_ k: String, _ v: String) -> some View {
        HStack {
            Text(k).font(.caption).foregroundStyle(NoxGoldPalette.goldMuted)
            Spacer()
            Text(v).font(.caption.monospaced().weight(.bold)).foregroundStyle(.white)
        }
    }
}

struct NoxRepoMarketView: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        HStack {
            Button { store.subRoute = .none } label: {
                Image(systemName: "chevron.left").foregroundStyle(.white).frame(width: 38, height: 38).background(NoxGoldPalette.cardObsidian, in: Circle())
            }
            Spacer()
            Text("Chợ nguồn").font(.headline.weight(.black)).foregroundStyle(.white)
            Spacer()
            Button("Nguồn gói") { store.subRoute = .repoSources }.font(.caption.weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
        }

        ForEach(store.marketPackages.filter { pkg in store.repoSources.first(where: { $0.id == pkg.sourceId })?.enabled == true }) { pkg in
            let installed = store.patches.contains(where: { $0.name == pkg.name })
            NoxGoldCard {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(pkg.name).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                            Text("\(pkg.sourceName) · \(pkg.version) · \(pkg.sizeLabel)").font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.goldMuted)
                        }
                        Spacer()
                        Button(installed ? "Đã cài" : "Cài gói") { store.installMarketPackage(pkg) }
                            .font(.caption2.weight(.black)).padding(.horizontal, 12).padding(.vertical, 6)
                            .background(installed ? NoxGoldPalette.deepSurface : NoxGoldPalette.gold24k, in: Capsule())
                            .foregroundStyle(installed ? NoxGoldPalette.gold24k : .black)
                    }
                    Text(pkg.summary).font(.caption2).foregroundStyle(NoxGoldPalette.textMuted)
                    Text("Đích: \(pkg.destPath)").font(.system(size: 10, design: .monospaced)).foregroundStyle(NoxGoldPalette.gold24k).lineLimit(1)
                }
                .padding(14)
            }
        }
    }
}

struct NoxRepoSourcesView: View {
    @EnvironmentObject var store: NoxManagerProStore
    @State private var name = ""
    @State private var url = ""
    @State private var dest = "/var/mobile/NOX_KING/Modules/"

    var body: some View {
        HStack {
            Button { store.subRoute = .none } label: {
                Image(systemName: "chevron.left").foregroundStyle(.white).frame(width: 38, height: 38).background(NoxGoldPalette.cardObsidian, in: Circle())
            }
            Spacer()
            Text("Nguồn gói").font(.headline.weight(.black)).foregroundStyle(.white)
            Spacer()
            Color.clear.frame(width: 38, height: 38)
        }

        NoxGoldCard {
            VStack(spacing: 8) {
                TextField("Tên nguồn", text: $name).textFieldStyle(.plain).font(.caption).foregroundStyle(.white).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                TextField("URL nguồn", text: $url).textFieldStyle(.plain).font(.caption.monospaced()).foregroundStyle(.white).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                TextField("Đường dẫn đích mặc định", text: $dest).textFieldStyle(.plain).font(.caption.monospaced()).foregroundStyle(NoxGoldPalette.gold24k).padding(10).background(NoxGoldPalette.deepSurface, in: RoundedRectangle(cornerRadius: 12))
                Button("+ Thêm & Đồng bộ nguồn") {
                    store.addRepoSource(name: name, url: url, defaultDest: dest)
                    name = ""; url = ""
                }
                .font(.caption.weight(.black)).foregroundStyle(.black).frame(maxWidth: .infinity).padding(10).background(NoxGoldPalette.gold24k, in: RoundedRectangle(cornerRadius: 12))
            }
            .padding(14)
        }

        ForEach($store.repoSources) { $repo in
            NoxGoldCard {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(repo.name).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                            Text(repo.url).font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.gold24k).lineLimit(1)
                        }
                        Spacer()
                        Toggle("", isOn: $repo.enabled).labelsHidden().tint(NoxGoldPalette.gold24k)
                    }
                    Text("Đích: \(repo.defaultDest)").font(.system(size: 10, design: .monospaced)).foregroundStyle(NoxGoldPalette.goldMuted).lineLimit(1)
                }
                .padding(14)
            }
        }
    }
}

struct NoxAppsBrowserView: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        HStack {
            Text("Duyệt dữ liệu ứng dụng...").font(.headline.weight(.black)).foregroundStyle(.white)
            Spacer()
        }
        ForEach(store.installedApps) { app in
            Button {
                store.draftBundleId = app.bundleId
                store.draftDestPath = app.destPath
                store.subRoute = .patchList
                store.notify("Đã chọn đích \(app.bundleId)")
            } label: {
                NoxGoldCard {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(app.name).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                            Text(app.bundleId).font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.textMuted)
                            Text(app.destPath).font(.system(size: 10, design: .monospaced)).foregroundStyle(NoxGoldPalette.goldMuted).lineLimit(1)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").foregroundStyle(NoxGoldPalette.textMuted)
                    }
                    .padding(14)
                }
            }
            .buttonStyle(.plain)
        }
    }
}

struct NoxCleanupView: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        let selectedMb = store.cleanupItems.filter { !$0.cleaned && $0.selected }.reduce(0) { $0 + $1.sizeMb }
        NoxGoldCard {
            VStack(spacing: 10) {
                HStack {
                    Text("DỮ LIỆU TẠM TOÀN MÁY").font(.system(size: 10, weight: .bold)).foregroundStyle(NoxGoldPalette.goldMuted)
                    Spacer()
                    Text(selectedMb >= 1000 ? String(format: "%.2f GB đã chọn", Double(selectedMb) / 1024.0) : "\(selectedMb) MB đã chọn")
                        .font(.caption.monospaced().weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                }
                Button("Xoá dữ liệu tạm đã chọn") { store.cleanSelectedApps() }
                    .font(.caption.weight(.black)).foregroundStyle(.black).frame(maxWidth: .infinity).padding(10).background(NoxGoldPalette.gold24k, in: RoundedRectangle(cornerRadius: 12))
            }
            .padding(14)
        }

        ForEach($store.cleanupItems) { $item in
            NoxGoldCard {
                HStack {
                    Button { if !item.cleaned { item.selected.toggle() } } label: {
                        HStack(spacing: 10) {
                            Image(systemName: item.cleaned ? "checkmark.circle.fill" : (item.selected ? "checkmark.square.fill" : "square"))
                                .foregroundStyle(item.cleaned ? .green : NoxGoldPalette.gold24k)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(item.appName).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                                Text(item.bundleId).font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.textMuted)
                                Text(item.cachePath).font(.system(size: 9.5, design: .monospaced)).foregroundStyle(NoxGoldPalette.goldMuted).lineLimit(1)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                    Spacer()
                    if item.cleaned {
                        Text("Sạch").font(.caption.monospaced().weight(.bold)).foregroundStyle(.green)
                    } else {
                        Button(item.sizeMb >= 1000 ? String(format: "%.2f GB", Double(item.sizeMb) / 1024.0) : "\(item.sizeMb) MB") {
                            store.cleanSingleApp(id: item.id)
                        }
                        .font(.caption2.monospaced().weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                    }
                }
                .padding(14)
            }
        }
    }
}

struct NoxBackupsView: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        NoxGoldCard {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Trung tâm sao lưu").font(.subheadline.weight(.black)).foregroundStyle(.white)
                    Text("Khôi phục nhanh dữ liệu gốc bất kỳ lúc nào").font(.caption2).foregroundStyle(NoxGoldPalette.textMuted)
                }
                Spacer()
                Button("+ Tạo bản lưu") {
                    store.backups.insert(NoxBackupSnapshot(id: UUID(), title: "NOX_Snapshot.tar", detail: "Sao lưu thủ công · \(store.patches.count) patch", timestamp: "Vừa xong"), at: 0)
                    store.notify("Đã tạo bản sao lưu mới.")
                }
                .font(.caption2.weight(.black)).foregroundStyle(.black).padding(.horizontal, 12).padding(.vertical, 8).background(NoxGoldPalette.gold24k, in: Capsule())
            }
            .padding(14)
        }

        ForEach(store.backups) { b in
            NoxGoldCard {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(b.title).font(.caption.weight(.bold)).foregroundStyle(.white)
                        Text(b.detail).font(.caption2).foregroundStyle(NoxGoldPalette.textMuted)
                        Text(b.timestamp).font(.system(size: 10, design: .monospaced)).foregroundStyle(NoxGoldPalette.goldMuted)
                    }
                    Spacer()
                    Button("Khôi phục") { store.notify("Đã khôi phục \(b.title)") }
                        .font(.caption2.monospaced().weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                }
                .padding(14)
            }
        }
    }
}

struct NoxSettingsView: View {
    @EnvironmentObject var store: NoxManagerProStore

    var body: some View {
        HStack {
            Button { store.subRoute = .none } label: {
                Image(systemName: "chevron.left").foregroundStyle(.white).frame(width: 38, height: 38).background(NoxGoldPalette.cardObsidian, in: Circle())
            }
            Spacer()
            Text("Cài đặt").font(.headline.weight(.black)).foregroundStyle(.white)
            Spacer()
            Color.clear.frame(width: 38, height: 38)
        }

        NoxGoldCard {
            VStack(spacing: 10) {
                HStack {
                    Text("👑").font(.title2)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("NOX MANAGER PRO").font(.subheadline.weight(.black)).foregroundStyle(.white)
                        Text("Luxury Obsidian Gold · v2.7.0").font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.gold24k)
                    }
                    Spacer()
                }
                Toggle("Auto Backup trước khi Patch", isOn: $store.autoBackupBeforePatch)
                    .font(.caption.weight(.bold)).foregroundStyle(.white).tint(NoxGoldPalette.gold24k)
            }
            .padding(14)
        }

        NoxGoldCard {
            VStack(spacing: 10) {
                Button {
                    UIPasteboard.general.string = "https://github.com/buithaihien"
                    store.notify("Đã sao chép GitHub: github.com/buithaihien")
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("GitHub").font(.caption.weight(.bold)).foregroundStyle(.white)
                            Text("github.com/buithaihien").font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.gold24k)
                        }
                        Spacer()
                        Text("Chép").font(.caption2.weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                    }
                }
                .buttonStyle(.plain)

                Divider()

                Button {
                    UIPasteboard.general.string = "0986946241"
                    store.notify("Đã sao chép Zalo Admin: 0986946241")
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Zalo Admin").font(.caption.weight(.bold)).foregroundStyle(.white)
                            Text("0986946241 · Bui Thai Hien").font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.gold24k)
                        }
                        Spacer()
                        Text("Chép").font(.caption2.weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                    }
                }
                .buttonStyle(.plain)
            }
            .padding(14)
        }
    }
}