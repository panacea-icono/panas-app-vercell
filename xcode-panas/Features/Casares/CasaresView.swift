import SwiftUI

struct CasaresView: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Text("Casares RWA")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.casares)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


