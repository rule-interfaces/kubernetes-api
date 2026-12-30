public import Byte
public import HTTP
public import HTTP_Router
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_2

extension Kubernetes.Path.Core.V1.Namespace.Service {
    public struct Proxy: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.Service {
    public var proxy: Kubernetes.Path.Core.V1.Namespace.Service.Proxy { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Service.Proxy {
    public func get(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.GetNamespaceNameQuery(path: path)
        )
    }

    public func post(_ query: KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.PostNamespaceNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.post(namespace: self.namespace, name: self.name, query, request)
    }

    public func put(_ query: KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.PutNamespaceNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.put(namespace: self.namespace, name: self.name, query, request)
    }

    public func patch(_ query: KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.PatchNamespaceNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.patch(namespace: self.namespace, name: self.name, query, request)
    }

    public func delete(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.DeleteNamespaceNameQuery(path: path)
        )
    }

    public func head(path: String? = nil) async throws(Kubernetes.Failure) {
        try await self.contract.core.v1.namespaces.services.proxy.head(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.HeadNamespaceNameQuery(path: path)
        )
    }

    public func options(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.namespaces.services.proxy.options(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.Request.OptionsNamespaceNameQuery(path: path)
        )
    }
}
