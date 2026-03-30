//
//  YurnTypePickerView.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI

struct YurnTypePickerView: View {
    
    private let pageTitle: String
    @Binding var type: YRNType?
    
    init(_ pageTitle: String = "Type", type: Binding<YRNType?>) {
        self.pageTitle = pageTitle
        _type = type
    }
    
    var body: some View {
        YurnSectionView(pageTitle, type: $type) {
            ScrollView(.horizontal) {
                HStack {
                    ForEach(YRNType.allCases, id: \.self) { type in
                        YurnTypeButton(type, $type)
                    }
                }
                .padding(.horizontal)
            }
            .scrollIndicators(.hidden, axes: .horizontal)
            .scrollClipDisabled()
        }
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}

