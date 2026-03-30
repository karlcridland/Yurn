//
//  YurnImagePreView.swift
//  Yurn
//
//  Created by Karl Cridland on 29/03/2026.
//

import SwiftUI

struct YurnImagePreView: View {
    
    @Binding var image: UIImage?
    @Binding var type: YRNType?
    
    private let size: CGFloat = 160
    
    var body: some View {
        ZStack {
            if let image = image {
                Image(uiImage: image)
                    .frame(width: size, height: size)
            }
            else {
                Image(systemName: "photo")
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundStyle(fgColor)
                    .frame(width: size, height: size)
                    .background(bgColor)
            }
        }
        .frame(width: size, height: size)
        .cornerRadius(16, antialiased: true)
        .padding(.horizontal)
        .shadow(color: .yrnText.opacity(0.05), radius: 20)
    }
    
    var fgColor: Color {
        type?.pastel ?? .yrnText.opacity(0.6)
    }
    
    var bgColor: Color {
        type?.pastel.opacity(0.05) ?? .yrnWhite
    }
    
}
