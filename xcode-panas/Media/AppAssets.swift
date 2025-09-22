import SwiftUI
import AVKit

enum AppAssets {
	enum Video {
		static let background = ("fondo", "mp4", AVLayerVideoGravity.resizeAspectFill)
        static let logoMain = ("logo-panas", "mp4", AVLayerVideoGravity.resizeAspect)
		static let logoTelegramBot = ("panacea-bot-lostelegrambots", "mp4", AVLayerVideoGravity.resizeAspect)

        // Logos por Feature (usar fallback si no existe uno específico)
        static let tokenLogo = ("logo-panas", "mp4", AVLayerVideoGravity.resizeAspect)
        static let vaserLogo = ("vaser-token-logo", "mp4", AVLayerVideoGravity.resizeAspect)
        static let gamesLogo = ("games-logo", "mp4", AVLayerVideoGravity.resizeAspect)
        static let kuchiuyasLogo = ("Banner_Animado_de_Cerdos_Kuchiuyas", "mp4", AVLayerVideoGravity.resizeAspect)
        static let fibonacciLogo = ("index", "mp4", AVLayerVideoGravity.resizeAspect)
        static let assetsLogo = ("Video_Criptomoneda_Panas_Stable_Token", "mp4", AVLayerVideoGravity.resizeAspect)
        static let casaresLogo = ("logo-panas", "mp4", AVLayerVideoGravity.resizeAspect)
        static let p2p2Logo = ("index", "mp4", AVLayerVideoGravity.resizeAspect)
        static let shopLogo = ("logo-panas", "mp4", AVLayerVideoGravity.resizeAspect)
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

    struct FeatureLogoView: View {
        let size: CGSize
        let video: (String, String, AVLayerVideoGravity)
        var body: some View {
            LoopingVideoView(
                resourceName: video.0,
                fileExtension: video.1,
                videoGravity: video.2,
                isMuted: true
            )
            .frame(width: size.width, height: size.height)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .shadow(radius: 8)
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
