import SwiftUI

struct FibonacciView: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
				Text("Fibonacci")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.fibonacci)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


