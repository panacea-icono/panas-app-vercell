//
//  ContentView.swift
//  xcode-panas
//
//  Created by Nuevo Usuario on 22/9/25.
//

import SwiftUI
import AVKit
import AVFoundation

private struct BundleImage: View {
	let name: String
	let ext: String
	let size: CGFloat

	var body: some View {
		if let url = Bundle.main.url(forResource: name, withExtension: ext),
		   let data = try? Data(contentsOf: url),
		   let uiImg = UIImage(data: data) {
			Image(uiImage: uiImg)
				.resizable()
				.aspectRatio(contentMode: .fit)
				.frame(width: size, height: size)
		} else {
			Color.clear.frame(width: size, height: size)
		}
	}
}

private struct LinkRow: View {
	let title: String
	let url: URL

	var body: some View {
		Button(action: { UIApplication.shared.open(url) }) {
			HStack {
				Image(systemName: "link")
					.foregroundStyle(.white)
				Text(title)
					.foregroundStyle(.white)
					.underline()
				Spacer()
			}
			.padding(.vertical, 6)
			.padding(.horizontal, 12)
			.background(.black.opacity(0.25))
			.clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
		}
	}
}

struct ContentView: View {
	private var logoURL: URL? { (Bundle.main.object(forInfoDictionaryKey: "PANAS_LOGO_URL") as? String).flatMap(URL.init(string:)) }
	private var websiteURL: URL? { (Bundle.main.object(forInfoDictionaryKey: "PANAS_WEBSITE_URL") as? String).flatMap(URL.init(string:)) }
	private var tokenURL: URL? { (Bundle.main.object(forInfoDictionaryKey: "PANAS_TOKEN_URL") as? String).flatMap(URL.init(string:)) }
	private var telegramURL: URL? { (Bundle.main.object(forInfoDictionaryKey: "PANAS_TELEGRAM_URL") as? String).flatMap(URL.init(string:)) }

	var body: some View {
		ZStack {
			AppAssets.BackgroundView()
				.ignoresSafeArea()

			VStack(spacing: 16) {
				Button(action: { if let url = logoURL { UIApplication.shared.open(url) } }) {
					AppAssets.MainLogoView(size: .init(width: 220, height: 220))
				}

				Text("Hola Panacea ⚡")
					.font(.system(size: 22, weight: .semibold))
					.foregroundStyle(.white)

				if let telegramURL {
					Button(action: { UIApplication.shared.open(telegramURL) }) {
						AppAssets.TelegramBotLogoView(size: .init(width: 140, height: 140))
					}
				}

				VStack(spacing: 8) {
					if let websiteURL { LinkRow(title: "Sitio Web", url: websiteURL) }
					if let tokenURL { LinkRow(title: "Token Panas", url: tokenURL) }
					if let telegramURL { LinkRow(title: "Telegram", url: telegramURL) }
				}
				.padding(.top, 8)
			}
			.padding(.horizontal, 20)
		}
	}
}

#Preview {
	ContentView()
}
