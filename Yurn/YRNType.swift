//
//  YRNType.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI

enum YRNType: String, CaseIterable {
    
    case movie = "Movie"
    case tvShow = "TV Show"
    case videoGame = "Video Game"
    case album = "Album"
    case book = "Book"
    case event = "Event"
    case other = "Other"
    
    var pastel: Color {
        switch self {
        case .movie: return .blue
        case .tvShow: return .green
        case .videoGame: return .yellow
        case .album: return .purple
        case .book: return .orange
        case .event: return .indigo
        case .other: return .red
        }
    }
    
    var systemImage: String {
        switch self {
        case .movie: return "movieclapper.fill"
        case .tvShow: return "tv.fill"
        case .videoGame: return "gamecontroller.fill"
        case .book: return "book.closed.fill"
        case .album: return "opticaldisc.fill"
        case .event: return "lanyardcard.fill"
        case .other: return "calendar"
        }
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}


