import Byte
import HTTP
import HTTP_Router
import Kubernetes
import Testing

@Suite struct `Kubernetes.Failure.Refusal Tests` {}

extension `Kubernetes.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Kubernetes.Path {
        Kubernetes.Path(
            Kubernetes.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a refusal keeps the status and the Status object of the server`() async {
        let cluster = Self.answering(
            .notFound,
            """
            {"kind":"Status","apiVersion":"v1","metadata":{},"status":"Failure","message":"pods \\"web\\" not found",
             "reason":"NotFound","details":{"name":"web","kind":"pods"},"code":404}
            """
        )
        await #expect {
            _ = try await cluster.core.v1.namespace("shop").pod("web").get()
        } throws: { error in
            guard case .refused(let status, let explanation)? = error as? Kubernetes.Failure else { return false }
            return status == .notFound && explanation?.reason == "NotFound" && explanation?.code == 404
                && explanation?.details?.name == "web" && explanation?.message == #"pods "web" not found"#
        }
    }

    @Test(arguments: ["try later", "{}", #"{"error":"of the proxied server"}"#])
    func `a refusal that is no Status object still gives its status`(body: String) async {
        let cluster = Self.answering(.serviceUnavailable, body)
        await #expect(throws: Kubernetes.Failure.refused(.serviceUnavailable, nil)) {
            _ = try await cluster.core.v1.namespace("shop").pod("web").get()
        }
    }
}
