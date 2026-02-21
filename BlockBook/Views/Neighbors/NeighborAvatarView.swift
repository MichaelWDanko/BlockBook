import SwiftUI

struct NeighborAvatarView: View {
    let photoData: Data?
    let name: String
    let size: CGFloat

    private var initials: String {
        name.split(separator: " ")
            .compactMap { $0.first.map(String.init) }
            .prefix(2)
            .joined()
            .uppercased()
    }

    var body: some View {
        Group {
            if let data = photoData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    Color.accentColor.opacity(0.15)
                    Text(initials.isEmpty ? "?" : initials)
                        .font(.system(size: size * 0.35, weight: .semibold))
                        .foregroundStyle(.accent)
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
    }
}

#Preview {
    HStack(spacing: 16) {
        NeighborAvatarView(photoData: nil, name: "Alice Smith", size: 44)
        NeighborAvatarView(photoData: nil, name: "Bob", size: 44)
        NeighborAvatarView(photoData: nil, name: "", size: 44)
    }
    .padding()
}
