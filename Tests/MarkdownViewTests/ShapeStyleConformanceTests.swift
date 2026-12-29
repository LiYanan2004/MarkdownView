import MarkdownView
import SwiftUI
import Testing

struct ShapeStyleConformanceTests {
    @Test("Linking MarkdownView does not add Equatable to AnyShapeStyle")
    func linkingMarkdownViewDoesNotChangeSwiftUIConformance() {
        let style: Any = AnyShapeStyle(Color.red)
        #expect(!(style is any Equatable))
    }
}
