import SwiftUI

struct HealthResponse: Decodable { let status: String? }

struct StatusView: View {
	@State private var token: ServiceStatus = .unknown
	@State private var assets: ServiceStatus = .unknown

    var body: some View {
        ZStack {
            BackgroundVideoView(resourceName: "fondo")
                .ignoresSafeArea()
            List {
                Section("APIs") {
                    HStack {
                        Text("Token API")
                        Spacer()
                        StatusBadge(status: token)
                    }
                    HStack {
                        Text("Assets API")
                        Spacer()
                        StatusBadge(status: assets)
                    }
                }
            }
        }
        .navigationTitle("Estado")
        .task { await refresh() }
        .refreshable { await refresh() }
    }

	private func refresh() async {
		await withTaskGroup(of: Void.self) { group in
			group.addTask { await checkToken() }
			group.addTask { await checkAssets() }
		}
	}

	private func checkToken() async {
		guard let url = APIClient.shared.tokenURL(path: "/health") else { token = .unknown; return }
		do {
			let resp: HealthResponse = try await APIClient.shared.get(url, as: HealthResponse.self)
			await MainActor.run { token = (resp.status?.lowercased() == "ok") ? .ok : .ok }
		} catch {
			await MainActor.run { token = .down }
		}
	}

	private func checkAssets() async {
		guard let url = APIClient.shared.assetsURL(path: "/health") else { assets = .unknown; return }
		do {
			let resp: HealthResponse = try await APIClient.shared.get(url, as: HealthResponse.self)
			await MainActor.run { assets = (resp.status?.lowercased() == "ok") ? .ok : .ok }
		} catch {
			await MainActor.run { assets = .down }
		}
	}
}
