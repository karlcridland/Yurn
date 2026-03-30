//
//  YurnFeedView.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI

struct YurnFeedView: View {
    
    @ObservedObject var viewModel: YurnFeedViewModel
    
    init(_ viewModel: YurnFeedViewModel? = nil) {
        _viewModel = ObservedObject(initialValue: viewModel ?? YurnFeedViewModel())
    }
    
    var body: some View {
        Text("Hello, World!")
    }
    
}
