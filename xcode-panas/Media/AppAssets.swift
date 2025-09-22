import SwiftUI
import AVKit

enum AppAssets {
	enum Video {
		static let background = ("fondo", "mp4", AVLayerVideoGravity.resizeAspectFill)
		static let logoMain = ("index", "mp4", AVLayerVideoGravity.resizeAspect)
		static let logoTelegramBot = ("panacea-bot-lostelegrambots", "mp4", AVLayerVideoGravity.resizeAspect)
	}

	enum ImageName {
		// Si luego agregas PNG/JPG al catálogo, centralízalos aquí
		// static let logoStatic = "logo"
	}

	// Vistas helper para usar los videos de forma consistente
	struct BackgroundView: View {
		var body: some View {
			LoopingVideoView(
				resourceName: Video.background.0,
				fileExtension: Video.background.1,
				videoGravity: Video.background.2,
				isMuted: true
			)
		}
	}

	struct MainLogoView: View {
		let size: CGSize
		var body: some View {
			LoopingVideoView(
				resourceName: Video.logoMain.0,
				fileExtension: Video.logoMain.1,
				videoGravity: Video.logoMain.2,
				isMuted: true
			)
			.frame(width: size.width, height: size.height)
			.clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
			.shadow(radius: 10)
		}
	}

	struct TelegramBotLogoView: View {
		let size: CGSize
		var body: some View {
			LoopingVideoView(
				resourceName: Video.logoTelegramBot.0,
				fileExtension: Video.logoTelegramBot.1,
				videoGravity: Video.logoTelegramBot.2,
				isMuted: true
			)
			.frame(width: size.width, height: size.height)
			.clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
			.shadow(radius: 8)
		}
	}
}
