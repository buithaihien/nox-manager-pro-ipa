import SwiftUI
import UniformTypeIdentifiers

// NOX MANAGER PRO (Luxury Obsidian Gold) — iOS SwiftUI Application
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
    var sizeLabel: String
    var enabled: Bool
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
    case cleanup = "Dọn dẹp"
    case backups = "Sao lưu"
}

@MainActor
final class NoxManagerProStore: ObservableObject {
    @Published var patches: [NoxPatchItem] = []
    @Published var selectedTab: NoxAppTab = .features
    @Published var showSettings: Bool = false
    @Published var toastMessage: String? = nil
    @Published var reclaimedGb: Double = 0.0

    @Published var cleanupItems: [NoxCleanupAppItem] = [
        NoxCleanupAppItem(id: UUID(), appName: "Free Fire", bundleId: "com.garena.ffvn", cachePath: "/Containers/Data/Application/ffvn/Library/Caches", sizeMb: 1180, selected: false, cleaned: false),
        NoxCleanupAppItem(id: UUID(), appName: "TikTok", bundleId: "com.zhiliaoapp.musically", cachePath: "/Containers/Data/Application/musically/Library/Caches", sizeMb: 1640, selected: false, cleaned: false),
        NoxCleanupAppItem(id: UUID(), appName: "YouTube", bundleId: "com.google.ios.youtube", cachePath: "/Containers/Data/Application/youtube/Library/Caches", sizeMb: 620, selected: false, cleaned: false),
        NoxCleanupAppItem(id: UUID(), appName: "Safari", bundleId: "com.apple.mobilesafari", cachePath: "/Containers/Data/Application/MobileSafari/Library/Caches", sizeMb: 510, selected: false, cleaned: false)
    ]

    var usedStorageGb: Double { max(80.0, 128.4 - reclaimedGb) }
    var availableStorageGb: Double { min(431.6, 383.6 + reclaimedGb) }

    func createPatch(name: String, bundleId: String, destPath: String) {
        let base = name.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: ".noxking", with: "")
        guard !base.isEmpty else { return }
        patches.insert(
            NoxPatchItem(
                id: UUID(),
                name: "\(base).noxking",
                bundleId: bundleId.isEmpty ? "com.garena.ffvn" : bundleId,
                destPath: destPath.isEmpty ? "/var/mobile/Containers/Data/Application/FreeFire/Documents/" : destPath,
                sizeLabel: "46 KB",
                enabled: false
            ),
            at: 0
        )
        toastMessage = "Đã tạo patch \(base).noxking"
    }

    func togglePatch(id: UUID) {
        guard let idx = patches.firstIndex(where: { $0.id == id }) else { return }
        patches[idx].enabled.toggle()
        toastMessage = "\(patches[idx].enabled ? "Đã áp dụng" : "Đã tắt") \(patches[idx].name)"
    }

    func cleanSelected() {
        let targets = cleanupItems.indices.filter { !cleanupItems[$0].cleaned && cleanupItems[$0].selected && cleanupItems[$0].sizeMb > 0 }
        guard !targets.isEmpty else { return }
        let freed = Double(targets.reduce(0) { $0 + cleanupItems[$1].sizeMb }) / 1024.0
        reclaimedGb += freed
        for i in targets {
            cleanupItems[i].cleaned = true
            cleanupItems[i].selected = false
            cleanupItems[i].sizeMb = 0
        }
        toastMessage = String(format: "Đã dọn sạch (+%.2f GB)", freed)
    }
}

enum NoxGoldPalette {
    static let bgObsidian = Color(red: 0.04, green: 0.035, blue: 0.025)
    static let cardObsidian = Color(red: 0.11, green: 0.095, blue: 0.072)
    static let gold24k = Color(red: 0.95, green: 0.82, blue: 0.48)
    static let goldMuted = Color(red: 0.79, green: 0.70, blue: 0.51)
}

struct NoxRootView: View {
    @EnvironmentObject var store: NoxManagerProStore
    @State private var showCreateSheet = false
    @State private var newName = ""
    @State private var newBundle = "com.garena.ffvn"
    @State private var newDest = "/var/mobile/Containers/Data/Application/FreeFire/Documents/"

    var body: some View {
        ZStack(alignment: .bottom) {
            NoxGoldPalette.bgObsidian.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 14) {
                    HStack {
                        HStack(spacing: 10) {
                            Image(systemName: "crown.fill")
                                .foregroundStyle(NoxGoldPalette.gold24k)
                                .padding(10)
                                .background(NoxGoldPalette.cardObsidian, in: RoundedRectangle(cornerRadius: 12))
                            VStack(alignment: .leading, spacing: 2) {
                                Text("NOX MANAGER PRO")
                                    .font(.headline.weight(.black))
                                    .foregroundStyle(.white)
                                Text("LUXURY OBSIDIAN GOLD · v2.7.0")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundStyle(NoxGoldPalette.goldMuted)
                            }
                        }
                        Spacer()
                        Button { store.showSettings = true } label: {
                            Image(systemName: "gearshape.fill")
                                .foregroundStyle(NoxGoldPalette.gold24k)
                                .padding(10)
                                .background(NoxGoldPalette.cardObsidian, in: Circle())
                        }
                    }

                    if let msg = store.toastMessage {
                        HStack {
                            Text(msg).font(.caption.weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                            Spacer()
                            Button("Đóng") { store.toastMessage = nil }.font(.caption2)
                        }
                        .padding(12)
                        .background(NoxGoldPalette.cardObsidian, in: RoundedRectangle(cornerRadius: 14))
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("STORAGE").font(.system(size: 10, weight: .bold)).foregroundStyle(NoxGoldPalette.goldMuted)
                            Spacer()
                            Text("\(store.patches.filter(\.enabled).count) patch active")
                                .font(.caption2.monospaced().weight(.bold)).foregroundStyle(NoxGoldPalette.gold24k)
                        }
                        Text(String(format: "%.1f GB of 512 GB Used", store.usedStorageGb))
                            .font(.headline.weight(.black)).foregroundStyle(.white)
                        ProgressView(value: min(1.0, store.usedStorageGb / 512.0)).tint(NoxGoldPalette.gold24k)
                        Text(String(format: "%.1f GB Available", store.availableStorageGb))
                            .font(.caption2).foregroundStyle(NoxGoldPalette.goldMuted)
                    }
                    .padding(16)
                    .background(NoxGoldPalette.cardObsidian, in: RoundedRectangle(cornerRadius: 22))

                    if store.selectedTab == .cleanup {
                        Button("Xoá dữ liệu tạm đã chọn") { store.cleanSelected() }
                            .font(.caption.weight(.black)).foregroundStyle(.black)
                            .frame(maxWidth: .infinity).padding(12)
                            .background(NoxGoldPalette.gold24k, in: RoundedRectangle(cornerRadius: 14))

                        ForEach($store.cleanupItems) { $item in
                            HStack {
                                Button {
                                    if !item.cleaned { item.selected.toggle() }
                                } label: {
                                    HStack(spacing: 10) {
                                        Image(systemName: item.cleaned ? "checkmark.circle.fill" : (item.selected ? "checkmark.square.fill" : "square"))
                                            .foregroundStyle(item.cleaned ? .green : NoxGoldPalette.gold24k)
                                        VStack(alignment: .leading) {
                                            Text(item.appName).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                                            Text(item.bundleId).font(.caption2.monospaced()).foregroundStyle(NoxGoldPalette.goldMuted)
                                        }
                                    }
                                }
                                .buttonStyle(.plain)
                                Spacer()
                                Text(item.cleaned ? "Sạch" : "\(item.sizeMb) MB")
                                    .font(.caption.monospaced().weight(.bold))
                                    .foregroundStyle(item.cleaned ? .green : NoxGoldPalette.gold24k)
                            }
                            .padding(14)
                            .background(NoxGoldPalette.cardObsidian, in: RoundedRectangle(cornerRadius: 18))
                        }
                    } else {
                        Button("+ Tạo patch .noxking mới") { showCreateSheet = true }
                            .font(.caption.weight(.black)).foregroundStyle(.black)
                            .frame(maxWidth: .infinity).padding(12)
                            .background(NoxGoldPalette.gold24k, in: RoundedRectangle(cornerRadius: 14))

                        ForEach(store.patches) { p in
                            HStack {
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(p.name).font(.subheadline.weight(.bold)).foregroundStyle(.white)
                                    Text(p.destPath).font(.system(size: 10, design: .monospaced)).foregroundStyle(NoxGoldPalette.goldMuted).lineLimit(1)
                                }
                                Spacer()
                                Button(p.enabled ? "ACTIVE" : "RAW") { store.togglePatch(id: p.id) }
                                    .font(.caption2.monospaced().weight(.black))
                                    .padding(.horizontal, 10).padding(.vertical, 6)
                                    .background(p.enabled ? NoxGoldPalette.gold24k : NoxGoldPalette.bgObsidian, in: Capsule())
                                    .foregroundStyle(p.enabled ? .black : NoxGoldPalette.goldMuted)
                            }
                            .padding(14)
                            .background(NoxGoldPalette.cardObsidian, in: RoundedRectangle(cornerRadius: 18))
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 10)
                .padding(.bottom, 96)
            }

            HStack {
                ForEach(NoxAppTab.allCases, id: \.self) { tab in
                    Button(tab.rawValue) { store.selectedTab = tab }
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(store.selectedTab == tab ? NoxGoldPalette.gold24k : NoxGoldPalette.goldMuted)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                }
            }
            .padding(.horizontal, 10)
            .background(NoxGoldPalette.cardObsidian, in: Capsule())
            .padding(.horizontal, 16)
            .padding(.bottom, 10)
        }
        .sheet(isPresented: $showCreateSheet) {
            VStack(spacing: 12) {
                Text("Tạo patch .noxking").font(.headline.weight(.black))
                TextField("Tên dự án", text: $newName).textFieldStyle(.roundedBorder)
                TextField("Bundle đích", text: $newBundle).textFieldStyle(.roundedBorder)
                TextField("Đường dẫn đích", text: $newDest).textFieldStyle(.roundedBorder)
                Button("Lưu patch") {
                    store.createPatch(name: newName, bundleId: newBundle, destPath: newDest)
                    newName = ""
                    showCreateSheet = false
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(20)
        }
        .sheet(isPresented: $store.showSettings) {
            VStack(spacing: 14) {
                Text("Cài đặt · NOX MANAGER PRO").font(.headline.weight(.black))
                Text("GitHub: github.com/buithaihien").font(.caption.monospaced())
                Text("Zalo Admin: 0986946241 · Bui Thai Hien").font(.caption.monospaced())
                Button("Đóng") { store.showSettings = false }.buttonStyle(.bordered)
            }
            .padding(20)
        }
    }
}