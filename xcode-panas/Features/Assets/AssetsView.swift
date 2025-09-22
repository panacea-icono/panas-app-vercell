import SwiftUI

struct AssetsView: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Text("Assets")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.assets)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


