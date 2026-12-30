public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Networking.V1 {
    public struct IngressClass: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Networking.V1 {
    public func ingressClass(_ name: String) -> Kubernetes.Path.Networking.V1.IngressClass { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Networking.V1.IngressClass {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1IngressClass {
        try await self.contract.networking.v1.ingressClasses.get(name: self.name, KubernetesContracts7.Networking.V1.IngressClasses.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.NetworkingV1IngressClassSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1IngressClass {
        try await self.contract.networking.v1.ingressClasses.replace(
            name: self.name,
            KubernetesContracts7.Networking.V1.IngressClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.IngressClasses.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts7.Networking.V1.IngressClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1IngressClass {
        try await self.contract.networking.v1.ingressClasses.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1IngressClassDeletion {
        try await self.contract.networking.v1.ingressClasses.delete(
            name: self.name,
            KubernetesContracts7.Networking.V1.IngressClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.IngressClasses.Request.Delete(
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
        spec: Kubernetes.NetworkingV1IngressClassSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1IngressClass> {
        try await self.contract.networking.v1.ingressClasses.replace(
            name: self.name,
            KubernetesContracts7.Networking.V1.IngressClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.IngressClasses.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Networking.V1.IngressClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1IngressClass> {
        try await self.contract.networking.v1.ingressClasses.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1IngressClassDeletion> {
        try await self.contract.networking.v1.ingressClasses.delete(
            name: self.name,
            KubernetesContracts7.Networking.V1.IngressClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.IngressClasses.Request.Delete(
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
