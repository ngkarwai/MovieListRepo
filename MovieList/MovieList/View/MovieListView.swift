//
//  MovieListView.swift
//  MovieList
//
//  Created by Kar Wai Ng on 14/03/2026.
//



import SwiftUI

struct MovieListView: View {
    @StateObject private var viewModel = MovieListViewModel()
    
    var body: some View {
        VStack {
            VStack(spacing: 0) {
                List(viewModel.moviesList) { movie in
                    CustomMovieCell(
                        title: movie.movieTitle,
                        releasedYear: movie.releaseYear,
                        shouldShowDivider: viewModel.moviesList.last?.movieTitle == movie.movieTitle,
                        isFirstItem: viewModel.moviesList.first?.movieTitle == movie.movieTitle)
                }
                .refreshable {
                    print("refresh")
                    viewModel.updateNextPage()
                    await viewModel.fetchMovies()
                }
            }
            .frame(maxHeight: .infinity)
        }
        .onAppear() {
            viewModel.fetchMovies()
        }
    }
}

#Preview {
    MovieListView()
}
