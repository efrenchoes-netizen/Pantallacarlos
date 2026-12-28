import SwiftUI
import WebKit
struct Bookmark: Identifiable { let id = UUID(); let title: String; let url: String }
struct ContentView: View {
    @State private var address = "https://www.youtube.com"
    @State private var current = URL(string: "https://www.youtube.com")!
    let bookmarks = [Bookmark(title:"YouTube",url:"https://www.youtube.com"),
                     Bookmark(title:"Twitch",url:"https://www.twitch.tv"),
                     Bookmark(title:"Web",url:"https://www.google.com")]
    var body: some View {
        VStack(spacing:12) {
            HStack { TextField("URL o búsqueda", text:$address).textFieldStyle(.roundedBorder)
                     Button("Ir"){ load(address) } }
            HStack { ForEach(bookmarks){ b in Button(b.title){ address=b.url; load(b.url) }.buttonStyle(.borderedProminent) } }
            WebView(url:$current)
            Text("Uso estacionado o pasajero. Sin mapas.").font(.footnote).foregroundStyle(.secondary)
        }.padding()
    }
    func load(_ s:String){
        if let u = URL(string:s), u.scheme != nil { current=u }
        else if let q=s.addingPercentEncoding(withAllowedCharacters:.urlQueryAllowed),
                let u=URL(string:"https://www.google.com/search?q="+q) { current=u }
    }
}
struct WebView: UIViewRepresentable {
    @Binding var url: URL
    func makeUIView(context:Context)->WKWebView{ let v=WKWebView(); v.load(URLRequest(url:url)); return v }
    func updateUIView(_ v:WKWebView, context:Context){ if v.url != url { v.load(URLRequest(url:url)) } }
}
