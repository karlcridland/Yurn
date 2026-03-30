//
//  YurnEditView.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI

// Each yurn event should have a title, a date, a type (movie, video game etc.), an (optional) image, and a description.

struct YurnEditView: View {
    
    @ObservedObject var viewModel: YurnEditViewModel
    
    init(_ viewModel: YurnEditViewModel? = nil) {
        _viewModel = ObservedObject(initialValue: viewModel ?? YurnEditViewModel())
    }
    
    var body: some View {
        List {
            YurnTypePickerView(type: $viewModel.type)
            
            YurnTextField("Title", "e.g. Project Hail Mary", text: $viewModel.title, type: $viewModel.type)
            
            YurnImagePickView(pageTitle: "Image", image: $viewModel.image, type: $viewModel.type)
            
            YurnDatePickView(start: $viewModel.start, finish: $viewModel.finish, type: $viewModel.type)
        }
        .background(.yrnBackground)
        .listStyle(.plain)
        .navigationTitle(viewModel.title == "" ? "New Event" : viewModel.title)
        .toolbarTitleDisplayMode(.inline)
        .navigationSubtitle("* required field")
        .toolbar {
            if (viewModel.canSaveModel) {
                ToolbarItem(placement: .primaryAction) {
                    Button("save") {
                        
                    }
                    .foregroundStyle(accent)
                }
            }
            
        }
    }
    
    var accent: Color {
        viewModel.type?.pastel ?? Color.primary
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}
