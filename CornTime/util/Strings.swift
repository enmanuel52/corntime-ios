//
//  Strings.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

extension String {
    func substring(of range: ClosedRange<Int>) -> String {
        let start = index(startIndex, offsetBy: range.lowerBound)
        let end = index(startIndex, offsetBy: range.upperBound)
        return String(self[start..<end])
    }
}
