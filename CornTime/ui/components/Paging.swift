//
//  Paging.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Combine
import Foundation

public struct PageInfo {
    var page: Int
    var totalPages: Int
}

public struct PageResult<Item> {
    let info: PageInfo
    let results: [Item]
}

public enum PageState {
    case loading
    case idle
    case completed

    var unavailable: Bool {
        switch self {
        case .loading, .completed:
            true
        case .idle:
            false
        }
    }
    
    var isLoading: Bool{
        switch self {
        case .loading:
            true
        default:
            false
        }
    }
}

@Observable
public class Paging<T> {
    typealias Response = Result<PageResult<T>, NetworkError>
    
    private let loadPage: (Int) async -> Response
    private let initialPage: Int

    private(set) var items = [T]()
    private(set) var state = PageState.idle
    private var loadedPages = [Int]()
    let errorSubject = PassthroughSubject<NetworkError, Never>()

    init(initialPage: Int = 1, loadPage: @escaping (Int) async -> Response) {
        self.initialPage = initialPage
        self.loadPage = loadPage
    }

    func loadNext() async {
        if state.unavailable { return }

        guard
            let page = loadedPages.isEmpty
                ? initialPage : loadedPages.last?.plus(1)
        else { return }

        state = .loading
        let result = await loadPage(page)
        switch result {
        case .success(let result):
            loadedPages.append(page)
            items.append(contentsOf: result.results)
            state = page == result.info.totalPages ? .completed : .idle
        case .failure(let error):
            state = .idle
            errorSubject.send(error)
        }
    }
}

extension Int {
    func plus(_ value: Int) -> Int {
        self + value
    }
}
