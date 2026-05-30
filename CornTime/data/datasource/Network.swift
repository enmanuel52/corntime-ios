//
//  Network.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

class Network{
    static func get(with endpoint: String, query: [String: String] = [:]) -> URLRequest? {
        var string = BASE_URL + endpoint
        string.append("?language=en")
        string.append("&api_key=\(API_KEY)")
        query.forEach { string.append("&\($0.key)=\($0.value)") }
        
        guard let url = URL(string: string) else {
            return nil
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        return request
    }
    
    static func safeCall<Dto: Codable, Model>(
        for request: URLRequest,
        mapper: (Dto) -> Model,
    ) async -> Result<Model, NetworkError> {
        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                return .failure(NetworkError.unknown)
            }

            // that weird operator gets wheter a value is contained
            if !(200..<300 ~= httpResponse.statusCode) {
                
                if httpResponse.statusCode == 401 {
                    return .failure(NetworkError.unauthorized)
                } else {
                    return .failure(NetworkError.unknown)
                }
            }

            guard let decoded = try? JSONDecoder().decode(Dto.self, from: data)
            else {
                print(String(data: data, encoding: .utf8))
                return .failure(NetworkError.parsingError)
            }

            return .success(mapper(decoded))
        } catch {
            return .failure(NetworkError.unknown)
        }
    }
}
