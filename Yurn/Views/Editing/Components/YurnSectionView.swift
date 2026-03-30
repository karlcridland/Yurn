//
//  YurnSectionView.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI

struct YurnSectionView<Content: View>: View {
    
    let title: String
    let optional: Bool
    @Binding var type: YRNType?
    @ViewBuilder let content: () -> Content

    init(_ title: String, optional: Bool = false, type: Binding<YRNType?>, @ViewBuilder content: @escaping () -> Content) {
        self.title = title
        self.optional = optional
        _type = type
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 2) {
                Text(title)
                    .font(.footnote)
                    .fontWeight(.semibold)
                    .opacity(0.8)
                    .padding(.leading)
                if !optional {
                    Text("*")
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundStyle(type?.pastel ?? .red)
                }
            }
            .padding(.bottom, 4)
            content()
        }
        .padding(.vertical)
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
        .listRowInsets(EdgeInsets())
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}

