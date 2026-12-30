public import Byte
public import HTTP
public import HTTP_Router
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_2

extension Kubernetes.Path.Core.V1.Namespace.Service {
    public struct ProxyStep: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
        package let path: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Service {
    public func proxy(_ path: String) -> Kubernetes.Path.Core.V1.Namespace.Service.ProxyStep { .init(contract: contract, namespace: namespace, name: name, path: path) }
}

extension Kubernetes.Path.Core.V1.Namespace.Service.ProxyStep {
    public func get(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.get(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.GetNamespaceNamePathQuery(path: path)
        )
    }

    public func post(_ query: KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.PostNamespaceNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.post(namespace: self.namespace, name: self.name, path: self.path, query, request)
    }

    public func put(_ query: KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.PutNamespaceNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.put(namespace: self.namespace, name: self.name, path: self.path, query, request)
    }

    public func patch(_ query: KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.PatchNamespaceNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.patch(namespace: self.namespace, name: self.name, path: self.path, query, request)
    }

    public func delete(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.delete(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.DeleteNamespaceNamePathQuery(path: path)
        )
    }

    public func head(path: String? = nil) async throws(Kubernetes.Failure) {
        try await self.contract.core.v1.namespaces.services.proxy.head(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.HeadNamespaceNamePathQuery(path: path)
        )
    }

    public func options(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.options(
            namespace: self.namespace,
            name: self.name,
            path: self.path,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.OptionsNamespaceNamePathQuery(path: path)
        )
    }
}
