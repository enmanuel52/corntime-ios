//
//  Strings.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

extension NetworkError {
    var message: String {
        switch self {
        case .unauthorized:
            return String(localized:"Unauthorized")
        case .parsingError:
            return String(localized:"Invalid data")
        case .unknown:
            return String(localized:"Unknown error")
        }
    }
}

extension Theme {
    var message: String {
        switch self {
        case .light:
            return String(localized: "Light")
        case .dark:
            return String(localized:"Dark")
        case .system:
            return String(localized:"System")
        }
    }
}
