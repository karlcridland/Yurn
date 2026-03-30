//
//  YurnTextField.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI

struct YurnTextField: View {
    
    private let pageTitle: String
    let title: String
    @Binding var text: String
    @Binding var type: YRNType?
    
    init(_ pageTitle: String, _ title: String, text: Binding<String>, type: Binding<YRNType?>) {
        self.pageTitle = pageTitle
        self.title = title
        _text = text
        _type = type
    }
    
    var body: some View {
        YurnSectionView(pageTitle, type: $type) {
            TextField(title, text: $text)
                .font(.headline)
                .padding(14)
                .background()
                .cornerRadius(16, antialiased: true)
                .padding(.horizontal)
                .shadow(color: .black.opacity(0.05), radius: 20)
        }
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}
