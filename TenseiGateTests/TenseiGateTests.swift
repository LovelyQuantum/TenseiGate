import XCTest
import TenseiCore
import TenseiDesign
import TenseiSystem

final class TenseiGateTests: XCTestCase {
  func testPlatformSupportUsesAppleSiliconAndMacOS15Minimum() {
    let validation = PlatformSupport.currentValidation()

    XCTAssertEqual(PlatformSupport.minimumMacOS.majorVersion, 15)
    XCTAssertTrue(validation.isMinimumMacOSSatisfied)

    #if arch(arm64)
    XCTAssertTrue(validation.isAppleSilicon)
    #else
    XCTAssertFalse(validation.isAppleSilicon)
    #endif
  }

  func testAppLibraryStoreUpsertsRecordsByIdentifier() async {
    let store = AppLibraryStore()
    let id = UUID()
    let first = AppRecord(id: id, displayName: "First")
    let replacement = AppRecord(id: id, displayName: "Replacement")

    await store.upsert(first)
    await store.upsert(replacement)

    let records = await store.list()
    XCTAssertEqual(records, [replacement])
  }

  func testGlassAppearanceIdentifiersAreStable() {
    XCTAssertEqual(GlassAppearance.regular.id, "regular")
    XCTAssertEqual(GlassAppearance.clear.id, "clear")
  }
}
