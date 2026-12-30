public import Byte
public import HTTP
public import HTTP_Router
public import Kubernetes_Contracts_10

extension Kubernetes.Path.Core.V1.Node {
    public struct ProxyStep: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
        package let path: String
    }
}

extension Kubernetes.Path.Core.V1.Node {
    public func proxy(_ path: String) -> Kubernetes.Path.Core.V1.Node.ProxyStep { .init(contract: contract, name: name, path: path) }
}

extension Kubernetes.Path.Core.V1.Node.ProxyStep {
    public func get(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.get(name: self.name, path: self.path, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.GetNamePathQuery(path: path))
    }

    public func post(_ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PostNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.post(name: self.name, path: self.path, query, request)
    }

    public func put(_ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PutNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.put(name: self.name, path: self.path, query, request)
    }

    public func patch(_ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PatchNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.patch(name: self.name, path: self.path, query, request)
    }

    public func delete(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.delete(name: self.name, path: self.path, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.DeleteNamePathQuery(path: path))
    }

    public func head(path: String? = nil) async throws(Kubernetes.Failure) {
        try await self.contract.core.v1.nodes.proxy.head(name: self.name, path: self.path, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.HeadNamePathQuery(path: path))
    }

    public func options(path: String? = nil) async throws(Kubernetes.Failure) -> [Byte] {
        try await self.contract.core.v1.nodes.proxy.options(name: self.name, path: self.path, KubernetesContracts10.Core.V1.Nodes.Proxy.Request.OptionsNamePathQuery(path: path))
    }
}
