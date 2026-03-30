//
//  YurnEditViewModel.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import Combine
import SwiftUI

class YurnEditViewModel: ObservableObject {
    
    @Published var event: YRNEvent?
    
    @Published var title: String = ""
    @Published var type: YRNType?
    @Published var start: YRNDate?
    @Published var finish: YRNDate?
    @Published var image: UIImage?
    
    init(_ event: YRNEvent? = nil) {
        self.event = event
    }
    
    private func applyEvent(_ event: YRNEvent) {
        self.title = event.title
        self.type = event.type
        self.start = event.start
        self.finish = event.finish
        self.image = event.image
    }
    
    var canSaveModel: Bool {
        !title.isEmpty && type != nil && start != nil && finish != nil
    }
    
}
