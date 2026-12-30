public import Byte
import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public struct PortForward: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public var portForward: Kubernetes.Path.Core.V1.Namespace.Pod.PortForward { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod.PortForward {
    public func get(ports: [Int32]? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.portForward.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request.GetQuery(ports: ports)
        )
    }

    public func post(ports: [Int32]? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.portForward.post(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request.PostQuery(ports: ports)
        )
    }
}
