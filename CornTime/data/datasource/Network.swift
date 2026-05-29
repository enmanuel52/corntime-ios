//
//  Network.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

class Network{
    static func get(with endpoint: String) -> URLRequest? {
        guard let url = URL(string: BASE_URL + endpoint) else {
            return nil
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("api_key", forHTTPHeaderField: API_KEY)

        return request
    }
}
