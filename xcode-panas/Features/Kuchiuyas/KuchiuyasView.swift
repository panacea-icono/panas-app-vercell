import SwiftUI

struct KuchiuyasView: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Text("Kuchiuyas")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.kuchiuyas)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


