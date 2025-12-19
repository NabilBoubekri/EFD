//
//  APIClient.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by Nabil Boubekri on 18/12/2025.
//

import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case server(status: Int, body: String)
    case decoding(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL"
        case .invalidResponse: return "Invalid response"
        case .server(let status, let body): return "Server error \(status): \(body)"
        case .decoding(let e): return "Decoding error: \(e.localizedDescription)"
        }
    }
}

final class APIClient {
    static let shared = APIClient()
    private init() {}

    private lazy var decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.dateDecodingStrategy = .iso8601
        return d
    }()

    private lazy var encoder: JSONEncoder = {
        let e = JSONEncoder()
        e.dateEncodingStrategy = .iso8601
        return e
    }()

    func request<T: Decodable>(
        _ path: String,
        method: String = "GET",
        query: [URLQueryItem] = [],
        body: Encodable? = nil,
        token: String?
    ) async throws -> T {

        guard var comps = URLComponents(string: APIConfig.baseURL + path) else {
            throw APIError.invalidURL
        }
        if !query.isEmpty { comps.queryItems = query }

        guard let url = comps.url else { throw APIError.invalidURL }

        var req = URLRequest(url: url)
        req.httpMethod = method
        req.setValue("application/json", forHTTPHeaderField: "Accept")

        if let token {
            req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        if let body {
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = try encoder.encode(AnyEncodable(body))
        }

        logRequest(req)

        let (data, resp) = try await URLSession.shared.data(for: req)

        logResponse(data: data, response: resp)

        guard let http = resp as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        if !(200...299).contains(http.statusCode) {
            let bodyStr = String(data: data, encoding: .utf8) ?? ""
            throw APIError.server(status: http.statusCode, body: bodyStr)
        }

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            print("DECODING ERROR:", error)
            throw APIError.decoding(error)
        }
    }

}

struct AnyEncodable: Encodable {
    private let enc: (Encoder) throws -> Void
    init(_ wrapped: Encodable) { self.enc = wrapped.encode }
    func encode(to encoder: Encoder) throws { try enc(encoder) }
}

private func logRequest(_ request: URLRequest) {
    print("""
    --- API REQUEST ---
    URL: \(request.url?.absoluteString ?? "nil")
    METHOD: \(request.httpMethod ?? "nil")
    HEADERS: \(request.allHTTPHeaderFields ?? [:])
    BODY:
    \(request.httpBody.flatMap { String(data: $0, encoding: .utf8) } ?? "nil")
    -------------------
    """)
}

private func logResponse(data: Data, response: URLResponse) {
    let status = (response as? HTTPURLResponse)?.statusCode ?? -1
    print("""
    --- API RESPONSE ---
    STATUS: \(status)
    HEADERS: \((response as? HTTPURLResponse)?.allHeaderFields ?? [:])
    BODY:
    \(String(data: data, encoding: .utf8) ?? "nil")
    -------------------
    """)
}
