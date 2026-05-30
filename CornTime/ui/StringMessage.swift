//
//  Strings.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

extension NetworkError{
    var message: String {
        switch self {
        case .unauthorized:
            return "Unauthorized"
        case .parsingError:
            return "Invalid data"
        case .unknown:
            return "Unknown error"
        }
    }
}
