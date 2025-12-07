//
//  ApiClient.swift
//  efd-client
//
//  Created by Nabil Boubekri on 26/11/2025.
//

import Foundation

enum HttpMethod: String {
    case POST
    case GET
    case DELETE
    case PATCH
}

struct Endpoint {
    var method: HttpMethod
    var path: String
    var requiresAuth: Bool = false
}

final class ApiClient {
    static let shared = ApiClient()
    
    private let baseURL = URL(string: "http://localhost:3000")!
    private let urlSession: URLSession
    private let jsonDecoder: JSONDecoder
    private var accessToken: String?
    private var refreshToken: String?
    
    private init(
        urlSession: URLSession = .shared,
        jsonDecoder: JSONDecoder = JSONDecoder()
    ) {
        self.urlSession = urlSession
        self.jsonDecoder = jsonDecoder
    }
    
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        try await request(endpoint, body: Optional<String>.none as String?)
    }
    
    func request<T: Decodable, Body: Encodable>(_ endpoint: Endpoint, body: Body?) async throws -> T {
        var urlRequest = URLRequest(url: baseURL.appendingPathComponent(endpoint.path))
        urlRequest.httpMethod = endpoint.method.rawValue
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        if endpoint.requiresAuth, let token = getAccessToken() {
            urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        if let body = body {
            urlRequest.httpBody = try JSONEncoder().encode(body)
        }
        
        print("Calling \(urlRequest.httpMethod ?? "") \(urlRequest.url?.absoluteString ?? "")")
        
        let (data, response) = try await urlSession.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
//        print("----- API RESPONSE DEBUG -----")
//        print("Status Code:", httpResponse.statusCode)
//        print("Headers:", httpResponse.allHeaderFields)
//        if let bodyString = String(data: data, encoding: .utf8) {
//            print("Body:", bodyString)
//        } else {
//            print("Body: <non printable>")
//        }
//        print("-------------------------------")
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try jsonDecoder.decode(T.self, from: data)
    }
    
    private func getAccessToken() -> String? {
        return accessToken
    }
    
    public func setAccessToken(_ token: String) {
        self.accessToken = token
    }
    
    private func getRefreshToken() -> String? {
        return refreshToken
    }
    
    public func setRefreshToken(_ token: String) {
        self.refreshToken = token
    }
}
