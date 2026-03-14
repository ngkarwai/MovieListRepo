//
//  MovieListViewModel.swift
//  MovieList
//
//  Created by Kar Wai Ng on 14/03/2026.
//


import Foundation

class MovieListViewModel: ObservableObject {
    @Published var tasks: [String] = []
    @Published var buttonClickedCount: Int = 0
    
    @Published var moviesList: [MovieItems] = []
    @Published var currentPage: Int = 1
    
    func fetchMovies() {
        Task {
            let movieList = try await getMovies(page: currentPage)
            if movieList.count > 0 {
                moviesList.append(contentsOf: movieList)
            }
        }
    }
    
    func updateNextPage() {
        currentPage += 1
    }
    
    
    let BASE_URL: String = "https://www.google.com"

    // Async function to fetch data
    func getMovies(page: Int = 1) async throws -> [MovieItems] {
        print("\("\(BASE_URL)/movies/page=\(page)/")")
        return mockMovies()
        guard let url = URL(string: "\(BASE_URL)/movies/page=\(page)/") else { throw APIError.invalidUrl }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw APIError.statusNotOk }
        return try JSONDecoder().decode([MovieItems].self, from: data)
    }
    
    func mockMovies() -> [MovieItems] {
        return [
            MovieItems(id: 0, movieTitle: "1", releaseYear: "2010", posterImg: ""),
            MovieItems(id: 1, movieTitle: "2", releaseYear: "2012", posterImg: ""),
            MovieItems(id: 2, movieTitle: "3", releaseYear: "1991", posterImg: ""),
            MovieItems(id: 3, movieTitle: "4", releaseYear: "1989", posterImg: ""),
            MovieItems(id: 4, movieTitle: "5", releaseYear: "2020", posterImg: ""),
            MovieItems(id: 5, movieTitle: "6", releaseYear: "2026", posterImg: ""),
            MovieItems(id: 6, movieTitle: "7", releaseYear: "2000", posterImg: ""),
            MovieItems(id: 7, movieTitle: "8", releaseYear: "2000", posterImg: ""),
        ]
    }
}
