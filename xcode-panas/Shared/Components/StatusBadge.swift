import SwiftUI

enum ServiceStatus { case unknown, ok, down }

struct StatusBadge: View {
	let status: ServiceStatus
	var body: some View {
		Text(label)
			.font(.caption.bold())
			.padding(.horizontal, 8).padding(.vertical, 4)
			.background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(color))
			.foregroundStyle(.white)
	}
	private var label: String { switch status { case .unknown: "Unknown"; case .ok: "OK"; case .down: "Down" } }
	private var color: Color { switch status { case .unknown: .gray; case .ok: .green; case .down: .red } }
}
