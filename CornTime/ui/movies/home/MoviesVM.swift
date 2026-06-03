//
//  MoviesViewModel.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//
import Observation

@Observable
class MoviesVM {
    
    let dataSource: MoviesDS
    
    var state = MoviesState()
    
    init(dataSource: MoviesDS) {
        self.dataSource = dataSource
    }
    
    func onLoadData() {
        Task {
            await loadData()
        }
    }
    
    // Rethink this design pattern
    private func loadData() async {
        state.loading = true
        
        // runnig in parallel
        async let upcomingCall = dataSource.getUpcoming(page: 1)
        async let nowPlayingCall = dataSource.getNowPlaying(page: 1)
        async let topRatedCall = dataSource.getTopRated(page: 1)
        async let popularCall = dataSource.getPopular(page: 1)
        
        let upcoming = await upcomingCall
        let nowPlaying = await nowPlayingCall
        let topRated = await topRatedCall
        let popular = await popularCall
        
        func handleError(_ error: NetworkError) {
            print(error)
            state.errorMessage = error.message
            state.loading = false
            return
        }
        
        switch upcoming {
        case .success(let movies):
            state.upcoming = movies.data
        case .failure(let error):
            handleError(error)
        }
        
        switch nowPlaying {
        case .success(let movies):
            state.nowPlaying = movies.data
        case .failure(let error):
            handleError(error)
        }
        
        switch topRated {
        case .success(let movies):
            state.topRated = movies.data
        case .failure(let error):
            handleError(error)
        }
        
        switch popular {
        case .success(let movies):
            state.popular = movies.data
        case .failure(let error):
            handleError(error)
        }
        
        state.loading = false
    }
    
    func dismissDialog() {
        state.errorMessage = nil
    }
    
    
}

@Observable
class MoviesState {
    var upcoming = [Movie]()
    var nowPlaying = [Movie]()
    var topRated = [Movie]()
    var popular = [Movie]()
    var loading = false
    var errorMessage: String? = nil
    
    var showAlert: Bool {
        get {
            errorMessage != nil
        }
        set {
            if !newValue {
                errorMessage = nil
            }
        }
    }
}
