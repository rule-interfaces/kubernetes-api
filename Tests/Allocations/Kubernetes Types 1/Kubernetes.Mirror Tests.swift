#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Mirrors of the types that hide a secret`() {
            // CEILING: Swift.Mirror stores its children as Any in storage of its own, and a child larger than an existential's three words takes a box: the metadata, the moment.
            let secret = Kubernetes.CoreV1Secret()
            Self.record("Kubernetes.CoreV1Secret.customMirror", expected: 5) { Benchmark.consume(secret.customMirror) }
            let status = Kubernetes.AuthenticationV1TokenRequestStatus()
            Self.record("Kubernetes.AuthenticationV1TokenRequestStatus.customMirror", expected: 5) { Benchmark.consume(status.customMirror) }
        }
    }
#endif
