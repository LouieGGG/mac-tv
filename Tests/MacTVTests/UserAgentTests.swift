import Testing
@testable import MacTV

@Suite
struct UserAgentTests {
    @Test func safariVersionIsSanitized() {
        #expect(UserAgent.sanitizedSafariVersion("16.6") == "16.6")
        #expect(UserAgent.sanitizedSafariVersion("18.6.2") == "18.6")
        #expect(UserAgent.sanitizedSafariVersion("26") == "26")
        #expect(UserAgent.sanitizedSafariVersion("") == nil)
        #expect(UserAgent.sanitizedSafariVersion("16..6") == nil)
        #expect(UserAgent.sanitizedSafariVersion("16.6 beta") == nil)
        #expect(UserAgent.sanitizedSafariVersion("9.1") == nil)
        #expect(UserAgent.sanitizedSafariVersion("1.2.3.4") == nil)
    }

    @Test func safariUserAgentNamesTheInstalledVersion() {
        #expect(UserAgent.safari(version: "16.6").contains("Version/16.6 Safari/605.1.15"))
        let expected = UserAgent.installedSafariVersion ?? "26.1"
        #expect(UserAgent.safari.contains("Version/\(expected) Safari/"))
    }
}
