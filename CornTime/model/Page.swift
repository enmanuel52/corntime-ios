//
//  Page.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

public class Page<T> {
    let data: [T]
    let totalPages: Int
    
    init (data: [T], totalPages: Int) {
        self.data = data
        self.totalPages = totalPages
    }
}
