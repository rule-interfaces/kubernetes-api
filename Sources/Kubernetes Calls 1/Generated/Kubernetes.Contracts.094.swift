public import Byte
public import HTTP
public import HTTP_Router
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public struct Proxy: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public var proxy: Kubernetes.Path.Core.V1.Namespace.Pod.Proxy { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod.Proxy {
    public func get(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.GetNamespaceNameQuery(path: path)
        )
    }

    public func post(_ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PostNamespaceNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.post(namespace: self.namespace, name: self.name, query, request)
    }

    public func put(_ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PutNamespaceNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.put(namespace: self.namespace, name: self.name, query, request)
    }

    public func patch(_ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PatchNamespaceNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.patch(namespace: self.namespace, name: self.name, query, request)
    }

    public func delete(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.DeleteNamespaceNameQuery(path: path)
        )
    }

    public func head(path: String? = nil) async throws(Kubernetes.Failure) {
        try await self.contract.core.v1.namespaces.pods.proxy.head(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.HeadNamespaceNameQuery(path: path)
        )
    }

    public func options(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.options(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.OptionsNamespaceNameQuery(path: path)
        )
    }
}
