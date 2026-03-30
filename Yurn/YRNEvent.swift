//
//  YRNEvent.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import Foundation
import UIKit

struct YRNEvent: Identifiable, Hashable {
    
    var id: UUID = UUID()
    var title: String
    var type: YRNType
    var image: UIImage?
    var start, finish: YRNDate
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    var sameDay: Bool {
        start == finish
    }
    
}
