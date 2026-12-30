#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Kubernetes_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Kubernetes.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Kubernetes.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            Self.record("Kubernetes.Indirect.init(_:)", expected: 1) { Benchmark.consume(Kubernetes.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Kubernetes.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Kubernetes.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
        }
    }
#endif
