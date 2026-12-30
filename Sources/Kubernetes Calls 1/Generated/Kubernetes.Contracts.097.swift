public import Byte
public import HTTP
public import HTTP_Router
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public struct ProxyStep: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
        package let path: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public func proxy(_ path: String) -> Kubernetes.Path.Core.V1.Namespace.Pod.ProxyStep { .init(contract: contract, namespace: namespace, name: name, path: path) }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod.ProxyStep {
    public func get(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.get(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.GetNamespaceNamePathQuery(path: path)
        )
    }

    public func post(_ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PostNamespaceNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.post(namespace: self.namespace, name: self.name, path: self.path, query, request)
    }

    public func put(_ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PutNamespaceNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.put(namespace: self.namespace, name: self.name, path: self.path, query, request)
    }

    public func patch(_ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PatchNamespaceNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.patch(namespace: self.namespace, name: self.name, path: self.path, query, request)
    }

    public func delete(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.delete(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.DeleteNamespaceNamePathQuery(path: path)
        )
    }

    public func head(path: String? = nil) async throws(Kubernetes.Failure) {
        try await self.contract.core.v1.namespaces.pods.proxy.head(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.HeadNamespaceNamePathQuery(path: path)
        )
    }

    public func options(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.pods.proxy.options(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.OptionsNamespaceNamePathQuery(path: path)
        )
    }
}
