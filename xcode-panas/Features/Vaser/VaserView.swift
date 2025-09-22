import SwiftUI

struct VaserView: View {
	var body: some View {
		ZStack {
			BackgroundVideoView(resourceName: "fondo")
				.ignoresSafeArea()
			VStack(spacing: 16) {
                AppAssets.FeatureLogoView(size: .init(width: 160, height: 160), video: AppAssets.Video.vaserLogo)
				Text("VASER")
					.font(.title2.weight(.semibold))
				Button("Abrir sitio") {
					UIApplication.shared.open(PANAS.vaser)
				}
				.buttonStyle(.borderedProminent)
			}
			.padding()
		}
	}
}


