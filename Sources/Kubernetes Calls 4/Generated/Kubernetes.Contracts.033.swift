public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Networking.V1.Namespace {
    public struct Ingress: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Networking.V1.Namespace {
    public func ingress(_ name: String) -> Kubernetes.Path.Networking.V1.Namespace.Ingress { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Networking.V1.Namespace.Ingress {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1Ingress {
        try await self.contract.networking.v1.namespaces.ingresses.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.NetworkingV1IngressSpec? = nil,
        status: Kubernetes.NetworkingV1IngressStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1Ingress {
        try await self.contract.networking.v1.namespaces.ingresses.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1Ingress {
        try await self.contract.networking.v1.namespaces.ingresses.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func delete(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1IngressDeletion {
        try await self.contract.networking.v1.namespaces.ingresses.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.Delete(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        ).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.NetworkingV1IngressSpec? = nil,
        status: Kubernetes.NetworkingV1IngressStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1Ingress> {
        try await self.contract.networking.v1.namespaces.ingresses.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1Ingress> {
        try await self.contract.networking.v1.namespaces.ingresses.patch(namespace: self.namespace, name: self.name, query, request)
    }

    public func deleteReply(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1IngressDeletion> {
        try await self.contract.networking.v1.namespaces.ingresses.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Request.Delete(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        )
    }
}
