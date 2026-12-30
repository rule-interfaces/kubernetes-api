public import Byte
import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public struct Attach: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public var attach: Kubernetes.Path.Core.V1.Namespace.Pod.Attach { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod.Attach {
    public func get(container: String? = nil, stderr: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, tty: Bool? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.attach.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Attach.Request.GetQuery(container: container, stderr: stderr, stdin: stdin, stdout: stdout, tty: tty)
        )
    }

    public func post(container: String? = nil, stderr: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, tty: Bool? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.attach.post(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Attach.Request.PostQuery(container: container, stderr: stderr, stdin: stdin, stdout: stdout, tty: tty)
        )
    }
}
