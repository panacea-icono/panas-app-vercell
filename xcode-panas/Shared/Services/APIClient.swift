import Foundation

struct AppConfig {
	let tokenBase: URL?
	let assetsBase: URL?
	let timeout: TimeInterval

	static let shared: AppConfig = {
		guard let url = Bundle.main.url(forResource: "AppConfig", withExtension: "plist"),
		      let data = try? Data(contentsOf: url),
		      let dict = (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil)) as? [String: Any]
		else {
			return AppConfig(tokenBase: nil, assetsBase: nil, timeout: 20)
		}
		let token = (dict["API_BASE_TOKEN"] as? String).flatMap(URL.init(string:))
		let assets = (dict["API_BASE_ASSETS"] as? String).flatMap(URL.init(string:))
		let timeoutSec = (dict["API_TIMEOUT"] as? NSNumber)?.doubleValue ?? 20
		return AppConfig(tokenBase: token, assetsBase: assets, timeout: timeoutSec)
	}()
}

final class APIClient {
	enum APIError: Error { case invalidURL, requestFailed(status: Int), decodingFailed, network(Error) }

	static let shared = APIClient()
	private let session: URLSession

	init(configuration: URLSessionConfiguration = .default) {
		configuration.timeoutIntervalForRequest = AppConfig.shared.timeout
		configuration.timeoutIntervalForResource = AppConfig.shared.timeout
		self.session = URLSession(configuration: configuration)
	}

	func endpoint(base: URL?, path: String, query: [URLQueryItem] = []) -> URL? {
		guard let base else { return nil }
		var comps = URLComponents(url: base, resolvingAgainstBaseURL: false)
		let cleaned = path.hasPrefix("/") ? String(path.dropFirst()) : path
		comps?.path = base.path.appending("/").appending(cleaned)
		if !query.isEmpty { comps?.queryItems = query }
		return comps?.url
	}

	func get<T: Decodable>(_ url: URL, as type: T.Type) async throws -> T {
		let (data, response): (Data, URLResponse)
		do { (data, response) = try await session.data(from: url) } catch { throw APIError.network(error) }
		let status = (response as? HTTPURLResponse)?.statusCode ?? -1
		guard status == 200 else { throw APIError.requestFailed(status: status) }
		do { return try JSONDecoder().decode(T.self, from: data) } catch { throw APIError.decodingFailed }
	}

	// Helpers for common bases
	func tokenURL(path: String, query: [URLQueryItem] = []) -> URL? { endpoint(base: AppConfig.shared.tokenBase, path: path, query: query) }
	func assetsURL(path: String, query: [URLQueryItem] = []) -> URL? { endpoint(base: AppConfig.shared.assetsBase, path: path, query: query) }
}
