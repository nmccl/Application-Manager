import SwiftUI

struct StatusBadgeView: View {
    let status: ApplicationStatus

    var body: some View {
        Text(status.displayLabel)
            .font(.caption)
            .fontWeight(.medium)
            .foregroundColor(status.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(status.badgeBackground)
            .clipShape(Capsule())
    }
}
