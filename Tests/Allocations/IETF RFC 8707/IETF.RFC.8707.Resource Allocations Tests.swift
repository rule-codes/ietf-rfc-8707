#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_8707
    import Testing

    extension Allocations {
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let server = "https://api.example.com/mcp"

        // CEILING: The resource keeps its URI in one object, and that object keeps the array of path segments.
        @Test
        func `Resource.init(_:) of a text`() {
            Self.record("IETF.RFC.`8707`.Resource.init(_: String)", expected: 2) {
                do { Benchmark.consume(try IETF.RFC.`8707`.Resource(Self.server)) } catch {}
            }
        }
    }
#endif
