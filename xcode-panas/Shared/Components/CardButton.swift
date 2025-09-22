import SwiftUI

struct CardButton: View {
	let title: String
	let subtitle: String
	let systemImage: String
	let action: () -> Void

	init(title: String, subtitle: String, systemImage: String, action: @escaping () -> Void) {
		self.title = title
		self.subtitle = subtitle
		self.systemImage = systemImage
		self.action = action
	}

	var body: some View {
		Button(action: action) {
			VStack(alignment: .leading, spacing: 8) {
				HStack(spacing: 10) {
					Image(systemName: systemImage)
						.font(.title2)
					Text(title)
						.font(.headline)
					Spacer()
				}
				Text(subtitle)
					.font(.subheadline)
					.foregroundStyle(.secondary)
			}
			.padding()
			.background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color(.secondarySystemBackground)))
		}
		.buttonStyle(.plain)
	}
}
