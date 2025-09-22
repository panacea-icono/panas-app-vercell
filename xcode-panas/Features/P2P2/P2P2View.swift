import SwiftUI

struct P2P2View: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Text("P2P2")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.p2p2)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


