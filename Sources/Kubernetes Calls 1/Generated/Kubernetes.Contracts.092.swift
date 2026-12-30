public import Byte
public import HTTP
public import HTTP_Router_Stream
import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public struct Log: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public var log: Kubernetes.Path.Core.V1.Namespace.Pod.Log { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod.Log {
    public func get(
        container: String? = nil,
        follow: Bool? = nil,
        insecureSkipTlsVerifyBackend: Bool? = nil,
        limitBytes: Int64? = nil,
        pretty: String? = nil,
        previous: Bool? = nil,
        sinceSeconds: Int64? = nil,
        stream: String? = nil,
        tailLines: Int64? = nil,
        timestamps: Bool? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Stream<[Byte], Kubernetes.Failure> {
        try await self.contract.core.v1.namespaces.pods.log.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Log.Request.GetQuery(
                container: container,
                follow: follow,
                insecureSkipTlsVerifyBackend: insecureSkipTlsVerifyBackend,
                limitBytes: limitBytes,
                pretty: pretty,
                previous: previous,
                sinceSeconds: sinceSeconds,
                stream: stream,
                tailLines: tailLines,
                timestamps: timestamps
            )
        )
    }
}
