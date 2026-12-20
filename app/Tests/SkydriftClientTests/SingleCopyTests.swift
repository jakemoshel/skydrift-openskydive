import Testing
@testable import SkydriftApp

/// One copy of the app at a time, and it runs from Applications.
@Suite struct SingleCopyTests {
    @Test func aCopyInTheInstallerWindowHasToMoveFirst() {
        #expect(SingleCopy.mustMove(path: "/Volumes/Skydrift 2/Skydrift.app", onReadOnlyDisk: true))
        #expect(SingleCopy.mustMove(path: "/private/var/folders/ab/T/AppTranslocation/1234/d/Skydrift.app", onReadOnlyDisk: true))
    }

    @Test func anInstalledOrBuiltCopyRuns() {
        #expect(!SingleCopy.mustMove(path: "/Applications/Skydrift.app", onReadOnlyDisk: false))
        #expect(!SingleCopy.mustMove(path: "/Users/me/openskydive/app/build/Skydrift.app", onReadOnlyDisk: false))
        #expect(!SingleCopy.mustMove(path: "/Volumes/Work/Applications/Skydrift.app", onReadOnlyDisk: false))  // a second drive
    }
}
