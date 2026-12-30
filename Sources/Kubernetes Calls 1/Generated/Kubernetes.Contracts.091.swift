public import Byte
import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public struct Exec: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public var exec: Kubernetes.Path.Core.V1.Namespace.Pod.Exec { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod.Exec {
    public func get(command: [String]? = nil, container: String? = nil, stderr: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, tty: Bool? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.exec.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request.GetQuery(command: command, container: container, stderr: stderr, stdin: stdin, stdout: stdout, tty: tty)
        )
    }

    public func post(command: [String]? = nil, container: String? = nil, stderr: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, tty: Bool? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.exec.post(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request.PostQuery(command: command, container: container, stderr: stderr, stdin: stdin, stdout: stdout, tty: tty)
        )
    }
}
