//
//  CustomMovieCell.swift
//  MovieList
//
//  Created by Kar Wai Ng on 14/03/2026.
//


import SwiftUI

// Defining a custom reusable button view
struct CustomMovieCell: View {
    var title: String
    var releasedYear: String
    var posterURL: String?
    
    var shouldShowDivider: Bool
    var isFirstItem: Bool = false
    var onAction: (() -> Void)? // Optional Action

    var body: some View {
        VStack() {
            if isFirstItem {
                Divider()
            }
            HStack() {
                AsyncImage(url: URL(string: posterURL == nil ? "placeholder" : posterURL!)) { image in
                            image.resizable()
                        } placeholder: {
                            ProgressView() // Shows a loading indicator while fetching
                        }
                VStack() {
                    Text("Title:" + title)
                        .fontWeight(.bold)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text("Released Year:" + releasedYear)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
            }
            .onTapGesture {
                if onAction != nil {
                    onAction?()
                }
            }
            if shouldShowDivider {
                Divider()
            }
        }
    }
}
