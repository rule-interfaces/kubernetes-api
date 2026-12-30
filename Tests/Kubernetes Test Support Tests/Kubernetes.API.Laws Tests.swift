import Kubernetes
import Kubernetes_Test_Support
import Testing

@Suite struct `Kubernetes.API.Laws Tests` {}

extension `Kubernetes.API.Laws Tests` {
    static let calls: [(call: Kubernetes.API.Call, method: HTTP.Method, target: String)] = [
        (.core(.v1(.pods(.list(.init(.init(labelSelector: "app=web")))))), .get, "/api/v1/pods?labelSelector=app%3Dweb"),
        (.core(.v1(.namespaces(.get(.init(namespace: "shop", .init()))))), .get, "/api/v1/namespaces/shop"),
        (
            .rbacAuthorization(.v1(.clusterRoles(.get(.init(name: "admin", .init()))))), .get,
            "/apis/rbac.authorization.k8s.io/v1/clusterroles/admin"
        ),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Kubernetes.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Kubernetes.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Kubernetes.API.Laws.reads(call))
    }
}
