//
//  YurnImagePickView.swift
//  Yurn
//
//  Created by Karl Cridland on 29/03/2026.
//

import SwiftUI

struct YurnImagePickView: View {
    
    let pageTitle: String
    @Binding var image: UIImage?
    @Binding var type: YRNType?
    
    init(pageTitle: String = "Image", image: Binding<UIImage?>, type: Binding<YRNType?>) {
        self.pageTitle = pageTitle
        _image = image
        _type = type
    }
    
    var body: some View {
        YurnSectionView(pageTitle, optional: true, type: $type) {
            HStack(alignment: .top) {
                YurnImagePreView(image: $image, type: $type)
                Spacer()
                VStack(alignment: .trailing) {
                    HStack {
                        YurnImagePickButton(systemName: image == nil ? "trash.slash" : "trash", type: $type) {
                            image = nil
                        }
                    }
                    .padding(.trailing)
                    Spacer()
                    Text("Use a clear background for best results.")
                        .font(.footnote)
                        .opacity(0.6)
                        .fontWeight(.medium)
                        .padding(.trailing)
                        .multilineTextAlignment(.trailing)
                }
            }
        }
        .frame(height: 200)
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}

