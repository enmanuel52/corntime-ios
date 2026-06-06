//
//  Network.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

class Network {
    let baseUrl: String
    let baseHeaders: [String: String]
    let baseQuery: [String: String]

    init(
        baseUrl: String,
        headers: [String: String] = [:],
        query: [String: String] = [:]
    ) {
        self.baseUrl = baseUrl
        self.baseHeaders = headers
        self.baseQuery = query
    }

    func get<T: Codable>(
        _ endPoint: String,
        query: [String: String] = [:],
        headers: [String: String] = [:]
    ) async throws -> T {

        let url = try buildURL(endPoint, query: query)

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        request.addHeaders(baseHeaders, headers)

        return try await proceed(request)
    }

    func post<T: Codable>(
        _ endPoint: String,
        body: Encodable,
        query: [String: String] = [:],
        headers: [String: String] = [:]
    ) async throws -> T {

        let url = try buildURL(endPoint, query: query)

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = try? JSONEncoder().encode(body)

        request.addHeaders(baseHeaders, headers)

        return try await proceed(request)
    }

    private func buildURL(
        _ endPoint: String,
        query: [String: String] = [:],
    ) throws -> URL {

        var string = baseUrl + endPoint

        for (key, value) in baseQuery {
            let prefix = string.contains("?") ? "&" : "?"
            string.append("\(prefix)\(key)=\(value)")
        }

        print(string)
        for (key, value) in query {
            let prefix = string.contains("?") ? "&" : "?"
            string.append("\(prefix)\(key)=\(value)")
        }

        guard let url = URL(string: string) else {
            throw NetworkError.unknown
        }
        return url
    }

    private func proceed<T: Codable>(_ request: URLRequest) async throws -> T {
        let (data, response) = try await URLSession.shared.data(
            for: request
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.unknown
        }

        // that weird operator gets wheter a value is contained
        if !(200..<300 ~= httpResponse.statusCode) {
            if httpResponse.statusCode == 401 {
                throw NetworkError.unauthorized
            } else {
                throw NetworkError.unknown
            }
        }

        let decoded: T
        do{
            decoded = try JSONDecoder().decode(T.self, from: data)
        } catch let error as DecodingError {
            print(String(data: data, encoding: .utf8) ?? "")
            print(error.debugDescription)
            throw NetworkError.parsingError
        } catch{
            print(error.localizedDescription)
            throw NetworkError.parsingError
        }

        return decoded
    }

    static func getDefault() -> Network {
        Network(
            baseUrl: BASE_URL,
            headers: ["Content-Type": "application/json"],
            query: [
                "language": "en", "api_key": ObfuscatedLiterals.$API_KEY,
            ]
        )
    }
}

extension URLRequest {
    mutating func addHeaders(_ headers: [String: String]...) {
        for header in headers {
            for (key, value) in header {
                self.setValue(value, forHTTPHeaderField: key)
            }
        }
    }
}

internal func runCatching<T>(_ body: () async throws -> T) async -> Result<
    T, NetworkError
> {
    do {
        let result = try await body()
        return .success(result)
    } catch {
        return .failure(error as? NetworkError ?? .unknown)
    }
}
