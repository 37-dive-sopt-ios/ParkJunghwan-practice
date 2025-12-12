//
//  NavigationExample.swift
//  SwiftUI_Tutorial
//
//  Created by 박정환 on 11/29/25.
//

import SwiftUI

struct NavigationExample: View {
    var body: some View {
        NavigationStack {
            NavigationLink("Teal") {
                ColorDetail(color: .teal)
            }
            
            NavigationLink {
                ColorDetail(color: .teal)
            } label: {
                Label("Work Folder", systemImage: "folder")
            }
            
            .navigationTitle("Colors")
        }
    }
}

struct ColorDetail: View {
    var color: Color

    var body: some View {
        color.navigationTitle(color.description)
    }
}

#Preview {
    NavigationExample()
}
