//
//  SwiftMathTypesettingTests.swift
//  MarkdownView
//

#if ENABLE_MATH_RENDERING

import SwiftMath
import Testing

@testable import MarkdownView

@Suite("SwiftMath Typesetting")
struct SwiftMathTypesettingTests {
    @Test(
        "Measures a formula's baseline from its own height",
        .tags(.math, .rendering)
    )
    @MainActor
    func measuresAFormulasBaselineFromItsOwnHeight() throws {
        let letter = try #require(
            SwiftMathTypesetting.metrics(for: "x", fontSize: 15, labelMode: .text)
        )
        let fraction = try #require(
            SwiftMathTypesetting.metrics(for: #"\frac{K}{N}"#, fontSize: 15, labelMode: .text)
        )

        #expect(letter.ascent > 0)
        #expect(fraction.ascent > letter.ascent)
    }

    @Test(
        "Finds no metrics for a formula SwiftMath can't typeset",
        .tags(.math, .rendering, .regression)
    )
    @MainActor
    func findsNoMetricsForAFormulaSwiftMathCantTypeset() {
        #expect(
            SwiftMathTypesetting.metrics(
                for: #"h(\text{ip}) \unknowncommand 2^{32}"#,
                fontSize: 15,
                labelMode: .text
            ) == nil
        )
    }

    @Test(
        "Uses Armenian text when SwiftMath can measure it",
        .tags(.math, .rendering, .regression)
    )
    @MainActor
    func measuresArmenianTextWhenSupported() {
        let label = MTMathUILabel()
        // SwiftMath 1.8 added fallback fonts. Measure the word without spaces or operators.
        label.latex = #"\text{մինչև}"#
        label.fontSize = 15
        label.labelMode = .display

        let metrics = SwiftMathTypesetting.metrics(
            for: #"0 \text{-ից մինչև } 2^{32} - 1"#, fontSize: 15, labelMode: .display
        )
        let supportsArmenian = label.intrinsicContentSize.width > 0
        #expect((metrics != nil) == supportsArmenian)
    }

    @Test("Measures Cyrillic text in a formula", .tags(.math, .rendering, .regression))
    @MainActor
    func measuresCyrillicText() {
        #expect(SwiftMathTypesetting.metrics(for: #"\text{до } 2^{32}"#, fontSize: 15, labelMode: .text) != nil)
    }

    @Test(
        "Rejects a formula containing a zero-width word joiner",
        .tags(.math, .rendering, .regression)
    )
    @MainActor
    func rejectsZeroWidthWordJoiner() {
        #expect(SwiftMathTypesetting.metrics(for: "x\\text{\u{2060}}", fontSize: 15, labelMode: .text) == nil)
    }
}

#endif
