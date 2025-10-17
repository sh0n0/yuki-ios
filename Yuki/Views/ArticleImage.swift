import Kingfisher
import SwiftUI

struct ArticleImage: View {
    let url: URL

    var body: some View {
        KFImage(url)
            .resizable()
            .scaledToFit()
            .frame(maxHeight: 200)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .padding(.vertical, 8)
    }
}

#Preview {
    VStack {
        ArticleImage(url: URL(string: "https://picsum.photos/200/300")!)
    }
    .padding()
}
