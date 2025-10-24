import SwiftUI

struct RandomArticleRowView: View {
    let article: ArticleDescription

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Group {
                if let url = article.thumbnailUrl, let imageURL = URL(string: url) {
                    ArticleImage(url: imageURL)
                        .frame(width: 100, height: 100)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                } else {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(Color(.tertiarySystemFill))
                        .frame(width: 100, height: 100)
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundStyle(.secondary)
                        )
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(article.title)
                    .font(.title3)
                    .bold()
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                Text(article.description)
                    .font(.body)
                    .lineLimit(4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

#Preview {
    RandomArticleRowView(
        article: ArticleDescription(
            title: "Sample Title", thumbnailUrl: nil,
            description: "This is a sample description for preview purposes."))
}
