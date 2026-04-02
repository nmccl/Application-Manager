import SwiftUI

/// Circular avatar showing company initials with a coloured background.
struct CompanyAvatarView: View {
    let initials: String
    var size: CGFloat = 44

    // Deterministic colour from initials
    private var avatarColor: Color {
        let palette: [Color] = [
            Color(red: 0.27, green: 0.55, blue: 0.95),
            Color(red: 0.22, green: 0.72, blue: 0.45),
            Color(red: 0.95, green: 0.60, blue: 0.20),
            Color(red: 0.70, green: 0.35, blue: 0.90),
            Color(red: 0.90, green: 0.28, blue: 0.28),
            Color(red: 0.20, green: 0.70, blue: 0.80),
        ]
        let hash = initials.unicodeScalars.reduce(0) { $0 + Int($1.value) }
        return palette[hash % palette.count]
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(avatarColor.opacity(0.15))
                .frame(width: size, height: size)
            Text(initials)
                .font(.system(size: size * 0.38, weight: .semibold))
                .foregroundColor(avatarColor)
        }
    }
}
