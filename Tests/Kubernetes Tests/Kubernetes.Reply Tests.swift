import Byte
import HTTP
import HTTP_Router
import IANA_Media_Types
import JSON
import Kubernetes
import Testing

@Suite struct `Kubernetes.Reply Tests` {}

extension `Kubernetes.Reply Tests` {
    static func answering(_ body: String, status: HTTP.Status = .ok) -> Kubernetes.Path {
        Kubernetes.Path(
            Kubernetes.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static let deployment = """
        {"kind":"Deployment","apiVersion":"apps/v1","metadata":{"name":"web","creationTimestamp":null,"finalizers":["foregroundDeletion"]},
         "spec":{"selector":{"matchLabels":{"app":"web"}},"template":{"metadata":{"creationTimestamp":null},"spec":{"containers":[{"name":"web"}]}}},
         "status":{"replicas":1}}
        """

    @Test
    func `a deletion that has to wait answers the object, and one that is done a Status`() async throws {
        let waiting = try await Self.answering(Self.deployment).apps.v1.namespace("shop").deployment("web").delete()
        guard case .appsV1Deployment(let deployment) = waiting else {
            Issue.record("no deployment: \(waiting)")
            return
        }
        #expect(deployment.metadata?.finalizers == ["foregroundDeletion"])
        #expect(deployment.status?.replicas == 1)

        let done = try await Self.answering(
            #"{"kind":"Status","apiVersion":"v1","metadata":{},"status":"Success","details":{"name":"web","kind":"deployments","uid":"u"}}"#
        ).apps.v1.namespace("shop").deployment("web").delete()
        guard case .metaV1Status(let status) = done else {
            Issue.record("no Status: \(done)")
            return
        }
        #expect(status.status == "Success")
        #expect(status.details?.name == "web")
    }

    @Test
    func `a deleted collection answers the list of what it held`() async throws {
        let list = try await Self.answering(
            #"{"kind":"DeploymentList","apiVersion":"apps/v1","metadata":{"resourceVersion":"9"},"items":[\#(Self.deployment)]}"#
        ).apps.v1.namespace("shop").deployments.deleteCollection(labelSelector: "app=web")
        #expect(list.items.map(\.metadata?.name) == ["web"])
        #expect(list.metadata?.resourceVersion == "9")
    }

    @Test
    func `an event without its time, and a limit range without limits, are read`() async throws {
        let event = try await Self.answering(
            #"{"kind":"Event","apiVersion":"events.k8s.io/v1","metadata":{"name":"e"},"eventTime":null,"reason":"Started"}"#
        ).events.v1.namespace("shop").event("e").get()
        #expect(event.eventTime == nil)
        #expect(event.reason == "Started")

        let range = try await Self.answering(#"{"kind":"LimitRange","metadata":{"name":"l"},"spec":{"limits":null}}"#)
            .core.v1.namespace("shop").limitRange("l").get()
        #expect(range.spec?.limits == nil)
    }

    @Test
    func `a port is a number or a name`() async throws {
        let service = try await Self.answering(
            #"{"kind":"Service","metadata":{"name":"s"},"spec":{"ports":[{"port":80,"targetPort":8080},{"port":443,"targetPort":"https"}]}}"#
        ).core.v1.namespace("shop").service("s").get()
        #expect(service.spec?.ports?.map(\.targetPort) == [.integer(8080), .text("https")])
    }

    @Test
    func `the values of a secret are read, and stand in no text of it`() async throws {
        let secret = try await Self.answering(#"{"kind":"Secret","metadata":{"name":"s"},"data":{"password":"aW52ZW50ZWQ="}}"#)
            .core.v1.namespace("shop").secret("s").get()
        let password = try #require(secret.data?["password"])
        #expect(String(decoding: password.bytes.map(\.bitPattern), as: UTF8.self) == "invented")
        #expect(String(reflecting: secret).contains("hidden"))
    }

    @Test
    func `a proxied server answers with a success and a body of its own`() async throws {
        let bytes = try await Self.answering("made", status: .created).core.v1.namespace("shop").service("web:80").proxy("orders/7")
            .post(.init(), .init("{}".utf8.map(Byte.init(bitPattern:)), as: .json))
        #expect(String(decoding: bytes.map(\.bitPattern), as: UTF8.self) == "made")
    }

    @Test
    func `the keys of a cluster are an object`() async throws {
        let keys = try await Self.answering(#"{"keys":[{"kid":"a"}]}"#).openid.v1.jwks.get()
        #expect(keys == .object([("keys", .array([.object([("kid", .string("a"))])]))]))
    }
}
