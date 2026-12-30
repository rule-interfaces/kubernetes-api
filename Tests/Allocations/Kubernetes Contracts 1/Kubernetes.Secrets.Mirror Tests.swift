#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Mirrors of the requests that hide a secret`() {
            // CEILING: Swift.Mirror stores its children as Any in storage of its own, and the metadata, larger than an existential's three words, takes a box.
            let create = KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Create()
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Create.customMirror", expected: 5) { Benchmark.consume(create.customMirror) }
            let replace = KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Replace()
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Replace.customMirror", expected: 5) { Benchmark.consume(replace.customMirror) }
        }
    }
#endif
