import Kingfisher
import SwiftUI

struct ReadingHistoryImage: View {
    let imageURLString: String?

    var body: some View {
        Group {
            if let imageURLString, let url = URL(string: imageURLString) {
                KFImage(url)
                    .onFailure { _ in }
                    .placeholder {
                        placeholder
                    }
                    .resizable()
                    .scaledToFill()
            } else {
                placeholder
            }
        }
        .frame(width: 48, height: 48)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .background(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(.quaternary)
        )
    }

    private var placeholder: some View {
        Image(systemName: "photo")
            .resizable()
            .scaledToFit()
            .symbolRenderingMode(.hierarchical)
            .foregroundStyle(.secondary)
            .padding(8)
    }
}

#Preview {
    VStack(spacing: 16) {
        HStack(spacing: 12) {
            ReadingHistoryImage(imageURLString: "https://picsum.photos/200/300")
            Text("With image URL")
        }
        HStack(spacing: 12) {
            ReadingHistoryImage(imageURLString: nil)
            Text("No image URL (placeholder)")
        }
    }
    .padding()
}
