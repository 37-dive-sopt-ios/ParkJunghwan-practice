//
//  NavigationPathExample.swift
//  SwiftUI_Tutorial
//
//  Created by 박정환 on 11/29/25.
//

import SwiftUI

struct NavigationPathExample: View {
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                Text("홈 화면")
                
                Button("Push View") {
                    path.append(1)
                }
            }
            .navigationDestination(for: Int.self) { step in
                StepView(step: step, path: $path)
            }
        }
    }
}

struct StepView: View {
    let step: Int
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {
            Text("\(step)단계")
                .font(.largeTitle)

            Button("다음으로") {
                path.append(step + 1)
                print(path)
            }

            Button("처음으로") {
                path = NavigationPath()
            }
        }
    }
}

#Preview {
    NavigationPathExample()
}
