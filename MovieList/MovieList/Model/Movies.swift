//
//  Movies.swift
//  MovieList
//
//  Created by Kar Wai Ng on 14/03/2026.
//


import Foundation

struct MovieItems: Identifiable, Codable {
    let id: Int
    let movieTitle: String
    let releaseYear: String
    let posterImg: String
    
    init(id: Int, movieTitle: String, releaseYear: String, posterImg: String) {
        self.id = id
        self.movieTitle = movieTitle
        self.releaseYear = releaseYear
        self.posterImg = posterImg
    }
}
