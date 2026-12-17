import Foundation
import Testing
@testable import MacTV

@Suite
struct ChromiumOnlySitesTests {
    @Test func lunaNeedsChromiumInEveryCountry() {
        #expect(ChromiumOnlySites.needsChromium(URL(string: "https://luna.amazon.com")!))
        #expect(ChromiumOnlySites.needsChromium(URL(string: "https://luna.amazon.es/")!))
        #expect(ChromiumOnlySites.needsChromium(URL(string: "https://LUNA.amazon.co.uk/game/x")!))
    }

    @Test func otherSitesStayInMacTV() {
        #expect(!ChromiumOnlySites.needsChromium(URL(string: "https://www.amazon.es")!))
        #expect(!ChromiumOnlySites.needsChromium(URL(string: "https://www.primevideo.com")!))
        #expect(!ChromiumOnlySites.needsChromium(URL(string: "https://notluna.amazon.com")!))
        #expect(!ChromiumOnlySites.needsChromium(URL(string: "https://www.netflix.com/browse")!))
    }

    @Test func prefersChromeThenEdgeThenBrave() {
        #expect(ChromiumOnlySites.browser { _ in true } == "com.google.Chrome")
        #expect(ChromiumOnlySites.browser { $0 != "com.google.Chrome" } == "com.microsoft.edgemac")
        #expect(ChromiumOnlySites.browser { $0 == BrowserChoice.braveBundleID } == BrowserChoice.braveBundleID)
        #expect(ChromiumOnlySites.browser { _ in false } == nil)
    }
}
