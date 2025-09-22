import SwiftUI

struct ShopView: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Text("Shop")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.shop)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


