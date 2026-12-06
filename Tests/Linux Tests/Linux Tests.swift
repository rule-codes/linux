import Linux
import Testing

@Suite
struct `Linux Tests` {
    @Test
    func `namespace exists`() {
        #expect(String(describing: Linux.self) == "Linux")
    }
}
