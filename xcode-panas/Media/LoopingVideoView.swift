import SwiftUI
import AVKit
import AVFoundation

struct LoopingVideoView: UIViewRepresentable {
	let resourceName: String
	let fileExtension: String
	let videoGravity: AVLayerVideoGravity
	let isMuted: Bool

	func makeUIView(context: Context) -> UIView {
		let view = UIView()
		view.backgroundColor = .black

		let playerLayer = AVPlayerLayer()
		playerLayer.videoGravity = videoGravity
		playerLayer.frame = view.bounds
		playerLayer.needsDisplayOnBoundsChange = true
		view.layer.addSublayer(playerLayer)

		context.coordinator.configurePlayer(for: playerLayer,
											resourceName: resourceName,
											fileExtension: fileExtension,
											isMuted: isMuted)

		return view
	}

	func updateUIView(_ uiView: UIView, context: Context) {
		guard let playerLayer = uiView.layer.sublayers?.compactMap({ $0 as? AVPlayerLayer }).first else { return }
		playerLayer.frame = uiView.bounds
	}

	func makeCoordinator() -> Coordinator {
		Coordinator()
	}

	final class Coordinator {
		private var playerLooper: AVPlayerLooper?
		private var queuePlayer: AVQueuePlayer?

		func configurePlayer(for layer: AVPlayerLayer,
						   resourceName: String,
						   fileExtension: String,
						   isMuted: Bool) {
			guard let url = Bundle.main.url(forResource: resourceName, withExtension: fileExtension) else { return }
			let asset = AVAsset(url: url)
			let item = AVPlayerItem(asset: asset)
			let queuePlayer = AVQueuePlayer()
			queuePlayer.isMuted = isMuted
			let looper = AVPlayerLooper(player: queuePlayer, templateItem: item)
			self.queuePlayer = queuePlayer
			self.playerLooper = looper
			layer.player = queuePlayer
			queuePlayer.play()
		}
	}
}
