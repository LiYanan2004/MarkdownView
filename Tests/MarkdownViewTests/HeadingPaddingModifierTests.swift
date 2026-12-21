#if os(macOS)
import AppKit
import MarkdownView
import SwiftUI
import Testing

@MainActor
struct HeadingPaddingModifierTests {
    private enum Style {
        static let itemSpacing: CGFloat = 6
    }

    @Test("Computed SwiftUI padding is applied to a button label")
    func computedPaddingUsesSwiftUIOverload() {
        let unpadded = NSHostingView(
            rootView: Button(action: {}) {
                Text("Label")
            }
            .buttonStyle(.plain)
        )
        let padded = NSHostingView(
            rootView: Button(action: {}) {
                Text("Label")
                    .padding(.vertical, Style.itemSpacing + 3)
            }
            .buttonStyle(.plain)
        )

        let delta = padded.fittingSize.height - unpadded.fittingSize.height
        #expect(abs(delta - 18) < 0.5)
    }
}
#endif
