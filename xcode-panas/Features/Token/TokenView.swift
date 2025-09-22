import SwiftUI

struct TokenView: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Text("Token PANAS")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.token)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


