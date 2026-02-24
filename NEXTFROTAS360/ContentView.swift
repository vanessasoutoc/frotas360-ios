//
//  ContentView.swift
//  NEXTFROTAS360
//
//  Created by Vanessa Silva Souto da Conceição on 23/02/26.
//

import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    typealias UIViewType = WKWebView
    
    let url: String
    
    func makeUIView(context: Context) -> WKWebView {
        let wb = WKWebView()
        
        if let myUrl = URL(string: url), UIApplication.shared.canOpenURL(myUrl) {
            wb.load(URLRequest(url: myUrl))
        } else {
            let message: String = "ERROR - url malformed :\(url)"
            wb.loadHTMLString("<h1>:\(message)</h1>", baseURL: nil)
        }
        return wb
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            WebView(url: "https://combustivel-dev.nextfrotas360.com.br")
                .navigationTitle(Text("NEXTFROTAS360"))
                .navigationBarTitleDisplayMode( .inline)
        }
    }
}

#Preview {
    ContentView()
}
