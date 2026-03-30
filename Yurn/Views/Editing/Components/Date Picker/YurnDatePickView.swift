//
//  YurnDatePickView.swift
//  Yurn
//
//  Created by Karl Cridland on 29/03/2026.
//

import SwiftUI

struct YurnDatePickView: View {
    
    private let pageTitle: String
    @Binding var type: YRNType?
    
    @Binding var start: YRNDate?
    @Binding var finish: YRNDate?
    
    init(_ pageTitle: String = "Date", start: Binding<YRNDate?>, finish: Binding<YRNDate?>, type: Binding<YRNType?>) {
        self.pageTitle = pageTitle
        _start = start
        _finish = finish
        _type = type
    }
    
    var body: some View {
        YurnSectionView(pageTitle, type: $type) {
        }
    }
    
}

#Preview {
    NavigationStack {
        YurnEditView()
    }
}
