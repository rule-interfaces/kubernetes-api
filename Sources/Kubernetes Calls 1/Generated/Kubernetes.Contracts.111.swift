public import Byte
public import HTTP
public import HTTP_Router
public import Kubernetes_Contracts_10

extension Kubernetes.Path.Core.V1.Node {
    public struct Proxy: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Node {
    public var proxy: Kubernetes.Path.Core.V1.Node.Proxy { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Core.V1.Node.Proxy {
    public func get(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.get(name: self.name, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.GetNameQuery(path: path))
    }

    public func post(_ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PostNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.post(name: self.name, query, request)
    }

    public func put(_ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PutNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.put(name: self.name, query, request)
    }

    public func patch(_ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PatchNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.patch(name: self.name, query, request)
    }

    public func delete(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.delete(name: self.name, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.DeleteNameQuery(path: path))
    }

    public func head(path: String? = nil) async throws(Kubernetes.Failure) {
        try await self.contract.core.v1.nodes.proxy.head(name: self.name, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.HeadNameQuery(path: path))
    }

    public func options(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.options(name: self.name, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.OptionsNameQuery(path: path))
    }
}
