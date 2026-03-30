//
//  HomeView.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI
import CoreData

struct HomeView: View {
    
    @State var hasDownloaded: Bool = false
    @State var showNewEvent: Bool = false

    var body: some View {
        NavigationStack {
            if !hasDownloaded {
                Text("Downloading")
            }
            else {
                YurnFeedView()
                    .toolbar {
                        ToolbarItemGroup(placement: .bottomBar) {
                            Spacer()
                            Button("new event", systemImage: "plus") {
                                self.showNewEvent.toggle()
                            }
                        }
                    }
                    .navigationDestination(isPresented: $showNewEvent) {
                        YurnEditView()
                            .background(.blue)
                    }
            }
        }
        .task {
            await YRNManager.shared.download()
            self.hasDownloaded = true
        }
    }
    
}

#Preview {
    HomeView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
