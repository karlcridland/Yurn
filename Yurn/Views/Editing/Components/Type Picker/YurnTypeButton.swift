//
//  YurnTypeButton.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI

struct YurnTypeButton: View {
    
    let type: YRNType
    @Binding var selected: YRNType?
    
    init(_ type: YRNType, _ selected: Binding<YRNType?>) {
        self.type = type
        _selected = selected
    }
    
    var body: some View {
        Button {
            withAnimation {
                selected = type
            }
        } label: {
            HStack {
                Image(systemName: type.systemImage)
                Text(type.rawValue)
                    .font(.footnote)
                    .fontWeight(.semibold)
            }
            .padding(14)
            .padding(.horizontal, 4)
            .background()
            .cornerRadius(16, antialiased: true)
            .shadow(color: .black.opacity(0.05), radius: 20)
        }
        .foregroundStyle((isOpaque ? type.pastel : type.pastel.opacity(0.6)).opacity(isOpaque ? 1 : 0.7))
        .backgroundStyle((isOpaque ? backgroundColor : .yrnWhite))
    }
    
    var isSelected: Bool {
        selected == type
    }
    
    var isOpaque: Bool {
        selected == type || selected == nil
    }
    
    var backgroundColor: Color {
        selected?.pastel.opacity(0.05) ?? type.pastel.opacity(0.05)
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}


