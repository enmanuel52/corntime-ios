//
//  MovieDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

class MovieDSImpl: MoviesDS {

    func getUpcoming(page: Int) async -> Result<Page<Movie>, NetworkError> {
        guard let request = Network.get(with: "movie/upcoming?page=\(page)")
        else {
            return Result.failure(NetworkError.unknown)
        }

        return await runNetworkCatching(for: request) {
            (response: PageDto<MovieDto>) in
            Page(
                data: response.data.map { $0.toModel() },
                totalPages: response.totalPages,
            )
        }
    }
}

func runNetworkCatching<Dto: Codable, Model>(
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
            return .failure(NetworkError.parsingError)
        }

        return .success(mapper(decoded))
    } catch {
        return .failure(NetworkError.unknown)
    }
}
