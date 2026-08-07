//
//  LinkDemoView.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 13/10/25.
//

import SwiftUI

struct LinkDemoView: View {
    let linkUrl = URL(string: "https://developer.apple.com/documentation/SwiftUI/Link")!
    
    var body: some View {
        List {
            Section("Initialization") {
                Link("Link Reference", destination: linkUrl)
                
                Link(destination: linkUrl) {
                    Label("Apple Developer Documentation", systemImage: "link")
                }
            }
            
            Section("Markdown") {
                Text("Kind of like [this](https://developer.apple.com/documentation/swiftui/text).")
//                Text("[Emergency?](tel:911)")
//                Text("[Need Help?](mailto:javiercruzsantiago@gmail.com)")
                Text("Custom implementation for [link](data:do-something)")
                    .environment(\.openURL, .init(handler: { url in
                        print("Do something with \(url)")
                        return .handled
                    }))
            }
        }
        .navigationTitle("Link")
    }
}

#Preview {
    NavigationStack {
        LinkDemoView()
    }
}
