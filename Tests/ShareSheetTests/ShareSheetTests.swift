import SwiftUI
import XCTest
@testable import ShareSheet

final class ShareSheetTests: XCTestCase {
    @MainActor
    func testShareSheetForwardsExcludedActivityTypes() throws {
        let view = Text("Share").shareSheet(
            items: ["An episode"],
            isPresented: .constant(false),
            excludedActivityTypes: [.copyToPasteboard, .print]
        )
        let content = try XCTUnwrap(view as? ModifiedContent<Text, ShareSheetModifer>)
        XCTAssertEqual(content.modifier.excludedActivityTypes, [.copyToPasteboard, .print])
    }

    @MainActor
    func testShareSheetAllowsUnfilteredActivities() throws {
        let view = Text("Share").shareSheet(
            items: ["An episode"],
            isPresented: .constant(false),
            excludedActivityTypes: nil
        )
        let content = try XCTUnwrap(view as? ModifiedContent<Text, ShareSheetModifer>)
        XCTAssertNil(content.modifier.excludedActivityTypes)
    }
}
