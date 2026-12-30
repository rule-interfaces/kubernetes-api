#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import JSON
    import Kubernetes
    import Kubernetes_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Kubernetes Client Tests` {}

    extension `Kubernetes Client Tests` {
        static let origin = IETF.RFC.`3986`.URI(unchecked: "https://cluster.example:6443")

        final class Asked: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            private let requests = Mutex<[HTTP.Router.Request]>([])

            func note(_ request: HTTP.Router.Request) { requests.withLock { $0.append(request) } }

            var all: [HTTP.Router.Request] { requests.withLock { $0 } }
        }

        static func cluster(_ asked: Asked, answering body: String, status: HTTP.Status = .ok) throws -> Kubernetes.Path {
            let network = HTTP.Client.answered { request in
                asked.note(request)
                return HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Kubernetes.client(access: .init(token: "invented"), origin: Self.origin, over: network)
            return Kubernetes.Path(Kubernetes.API(over: client))
        }

        static func cluster(_ asked: Asked, streaming chunks: [String]) throws -> Kubernetes.Path {
            let network = HTTP.Client(
                streaming: .answered { request in
                    asked.note(request)
                    return IETF.RFC.`9110`.Message.Response(
                        status: .ok,
                        content: HTTP.Client.Body(chunks: chunks.map { $0.utf8.map(Byte.init(bitPattern:)) })
                    )
                }
            )
            let client = try Kubernetes.client(access: .init(token: "invented"), origin: Self.origin, over: network)
            return Kubernetes.Path(Kubernetes.API(over: client))
        }

        static func text(_ request: HTTP.Router.Request) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `a deployment is made with one request, with its method, address, token and body`() async throws {
            let asked = Asked()
            let made = try await Self.cluster(asked, answering: `Kubernetes.Reply Tests`.deployment, status: .created)
                .apps.v1.namespace("shop").deployments.create(
                    spec: .init(
                        selector: .init(matchLabels: ["app": "web"]),
                        template: .init(
                            metadata: .init(labels: ["app": "web"]),
                            spec: .init(containers: [.init(name: "web", image: "nginx")])
                        ),
                        replicas: 2
                    ),
                    fieldManager: "tests",
                    apiVersion: "apps/v1",
                    kind: "Deployment",
                    metadata: .init(name: "web")
                )

            #expect(made.metadata?.name == "web")
            #expect(asked.all.count == 1)
            let request = try #require(asked.all.first)
            #expect(request.method == .post)
            #expect(
                request.target.reference == "https://cluster.example:6443/apis/apps/v1/namespaces/shop/deployments?fieldManager=tests"
            )
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Self.text(request)
                    == #"{"spec":{"selector":{"matchLabels":{"app":"web"}},"template":{"metadata":{"labels":{"app":"web"}},"spec":{"containers":[{"name":"web","image":"nginx"}]}},"replicas":2},"apiVersion":"apps/v1","kind":"Deployment","metadata":{"name":"web"}}"#
            )
        }

        @Test(arguments: ["application/apply-patch+yaml", "application/merge-patch+json", "application/json-patch+json"])
        func `a patch is sent as the kind the caller names`(type: String) async throws {
            let asked = Asked()
            let body = #"{"spec":{"replicas":3}}"#
            _ = try await Self.cluster(asked, answering: `Kubernetes.Reply Tests`.deployment).apps.v1.namespace("shop").deployment("web")
                .patch(.init(fieldManager: "tests", force: true), .init(body.utf8.map(Byte.init(bitPattern:)), as: .init(type)))

            let request = try #require(asked.all.first)
            #expect(request.method == .patch)
            #expect(
                request.target.reference
                    == "https://cluster.example:6443/apis/apps/v1/namespaces/shop/deployments/web?fieldManager=tests&force=true"
            )
            #expect(request.headers[.contentType].map(\.text) == [type])
            #expect(Self.text(request) == body)
        }

        @Test
        func `the options of a deletion are in its body, where the server reads them`() async throws {
            let asked = Asked()
            _ = try await Self.cluster(asked, answering: `Kubernetes.Reply Tests`.deployment).apps.v1.namespace("shop").deployment("web")
                .delete(gracePeriodSeconds: 0, propagationPolicy: "Foreground")

            let request = try #require(asked.all.first)
            #expect(request.target.reference == "https://cluster.example:6443/apis/apps/v1/namespaces/shop/deployments/web")
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(try JSON.parse(Self.text(request)) == JSON.parse(#"{"gracePeriodSeconds":0,"propagationPolicy":"Foreground"}"#))
        }

        static let events = [
            #"{"type":"ADDED","object":{"kind":"Pod","apiVersion":"v1","metadata":{"name":"web-1","resourceVersion":"11"}}}"# + "\n",
            #"{"type":"MODIFIED","object":{"kind":"Pod","apiVersion":"v1","metadata":{"name":"web-1","#,
            #""resourceVersion":"12"}}}"# + "\n" + #"{"type":"BOOKMARK","object":{"kind":"Pod","metadata":{"resourceVersion":"13"}}}"# + "\n",
        ]

        @Test
        func `a watch gives each change as it arrives, until the server closes it`() async throws {
            let asked = Asked()
            var read: [String] = []
            let changes = try await Self.cluster(asked, streaming: Self.events).core.v1.namespace("shop").pods
                .watch(allowWatchBookmarks: true, resourceVersion: "10")
            for try await change in changes {
                let pod = try Kubernetes.CoreV1Pod.coder.parse(json: change.object)
                read.append("\(change.type) \(pod.metadata?.resourceVersion ?? "")")
            }

            #expect(read == ["ADDED 11", "MODIFIED 12", "BOOKMARK 13"])
            let request = try #require(asked.all.first)
            #expect(request.method == .get)
            #expect(
                request.target.reference
                    == "https://cluster.example:6443/api/v1/namespaces/shop/pods?watch=true&allowWatchBookmarks=true&resourceVersion=10"
            )
            #expect(request.headers[.accept].map(\.text) == ["application/json"])
        }

        @Test
        func `a watch that is cut within a change throws after the changes before it`() async throws {
            var types: [String] = []
            let changes = try await Self.cluster(Asked(), streaming: Array(Self.events.prefix(2))).core.v1.pods.watch()
            await #expect(throws: Kubernetes.Failure.unreachable) {
                for try await change in changes { types.append(change.type) }
            }
            #expect(types == ["ADDED"])
        }

        @Test
        func `the log of a container arrives as its bytes, also while it is followed`() async throws {
            let asked = Asked()
            var bytes: [UInt8] = []
            let log = try await Self.cluster(asked, streaming: ["one\ntw", "o\n"]).core.v1.namespace("shop").pod("web-1").log
                .get(container: "web", follow: true)
            for try await chunk in log { bytes += chunk.map(\.bitPattern) }

            #expect(String(decoding: bytes, as: UTF8.self) == "one\ntwo\n")
            #expect(
                asked.all.first?.target.reference
                    == "https://cluster.example:6443/api/v1/namespaces/shop/pods/web-1/log?container=web&follow=true"
            )
        }

        @Test
        func `a client without a token sends none, as with a client certificate`() async throws {
            let asked = Asked()
            let network = HTTP.Client.answered { request in
                asked.note(request)
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"items":[]}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Kubernetes.client(origin: Self.origin, over: network)
            _ = try await Kubernetes.Path(Kubernetes.API(over: client)).core.v1.nodes.list()
            #expect(asked.all.first?.headers[.authorization].isEmpty == true)
        }
    }
#endif
