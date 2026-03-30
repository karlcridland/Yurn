//
//  YurnImagePickButton.swift
//  Yurn
//
//  Created by Karl Cridland on 29/03/2026.
//

import SwiftUI

struct YurnImagePickButton: View {
    
    let systemName: String
    @Binding var type: YRNType?
    let onClick: () -> Void
    
    private let size: CGFloat = 50
    
    var body: some View {
        Button(action: onClick) {
            HStack {
                Image(systemName: systemName)
                    .font(.title3)
                    .fontWeight(.medium)
                    .foregroundColor(fgColor)
            }
        }
        .frame(width: size, height: size)
        .background(bgColor)
        .cornerRadius(16, antialiased: true)
        .padding(.leading)
        .shadow(color: .black.opacity(0.05), radius: 20)
    }
    
    var fgColor: Color {
        type?.pastel ?? .yrnText.opacity(0.6)
    }
    
    var bgColor: Color {
        type?.pastel.opacity(0.05) ?? .yrnWhite
    }
    
}
