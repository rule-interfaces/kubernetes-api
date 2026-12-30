#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Kubernetes
    import Kubernetes_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the cluster's address and a token`() throws {
            // CEILING: http-client's HTTP.Client wraps its send in a new closure for the origin and one for the token; the token's field is a new string.
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://127.0.0.1:6443")
            Self.record("Kubernetes.client(access:origin:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Kubernetes.client(access: access, origin: origin, over: network))
                } catch {}
            }
        }
    }
#endif
