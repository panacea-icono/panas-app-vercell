import SwiftUI

struct HomeView: View {
	@State private var activeURL: URL?
	@State private var showStatus = false

	private var items: [(String, String, String, URL)] {
		[
			("Token", "Explora el token PANAS", "bitcoinsign.circle", PANAS.token),
			("Fibonacci", "Herramientas Fibonacci", "number", PANAS.fibonacci),
			("Vaser", "Cirugía VASER", "scalpel.fill", PANAS.vaser),
			("Casares", "RWA Casares", "house", PANAS.casares),
			("Assets", "Gestión de activos", "archivebox", PANAS.assets),
			("P2P2", "Pagos P2P2", "arrow.left.arrow.right", PANAS.p2p2),
			("Games", "Juegos", "gamecontroller", PANAS.games),
			("Shop", "Tienda", "cart", PANAS.shop),
			("Kuchiuyas", "NFTs Kuchiuyas", "seal", PANAS.kuchiuyas)
		]
	}

	var body: some View {
    NavigationStack {
        ZStack {
            BackgroundVideoView(resourceName: "fondo")
                .ignoresSafeArea()
            ScrollView {
				LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 12)], spacing: 12) {
					ForEach(items, id: \.0) { title, subtitle, icon, url in
						CardButton(title: title, subtitle: subtitle, systemImage: icon) {
							activeURL = url
						}
					}
				}
				.padding()
            }
			}
			.navigationTitle("PANAS")
			.toolbar {
				ToolbarItem(placement: .topBarTrailing) {
					Button("Estado") { showStatus = true }
				}
			}
			.sheet(item: $activeURL) { url in
				WebView(url: url)
					.ignoresSafeArea()
			}
			.sheet(isPresented: $showStatus) {
				NavigationStack { StatusView() }
			}
		}
	}
}

extension URL: @retroactive Identifiable { public var id: String { absoluteString } }
