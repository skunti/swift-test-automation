import Foundation

public enum HTTPError: Error {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case statusCode(Int, Data?)
}

public final class HTTPClient {
    public static let shared = HTTPClient()
    private let session: URLSession

    private init(session: URLSession = .shared) {
        self.session = session
    }

    @discardableResult
    public func request<T: Decodable>(
        _ path: String,
        method: String = "GET",
        baseURL: URL? = nil,
        body: Data? = nil,
        headers: [String: String] = [:],
        completion: @escaping (Result<T, Error>) -> Void
    ) -> URLSessionDataTask? {
        let base = baseURL ?? Config.baseURL
        guard let url = URL(string: path, relativeTo: base) else {
            completion(.failure(HTTPError.invalidURL))
            return nil
        }

        var req = URLRequest(url: url)
        req.httpMethod = method
        req.httpBody = body
        for (k,v) in headers { req.setValue(v, forHTTPHeaderField: k) }
        Logger.log("HTTP \(method) \(url.absoluteString)", level: .debug)

        let task = session.dataTask(with: req) { data, response, error in
            if let error = error {
                completion(.failure(HTTPError.requestFailed(error)))
                return
            }
            guard let http = response as? HTTPURLResponse else {
                completion(.failure(HTTPError.invalidResponse))
                return
            }
            guard (200...299).contains(http.statusCode) else {
                completion(.failure(HTTPError.statusCode(http.statusCode, data)))
                return
            }
            do {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                let obj = try decoder.decode(T.self, from: data ?? Data())
                completion(.success(obj))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
        return task
    }
}
