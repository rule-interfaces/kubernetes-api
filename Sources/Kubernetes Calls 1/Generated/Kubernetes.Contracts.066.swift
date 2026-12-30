public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1 {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Core.V1 {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Core.V1.Namespace { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public func bindings(
        target: Kubernetes.CoreV1ObjectReference,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Binding {
        try await self.contract.core.v1.namespaces.bindings(
            namespace: self.namespace,
            KubernetesContracts10.Core.V1.Namespaces.Request.BindingsQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts10.Core.V1.Namespaces.Request.Bindings(target: target, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace {
        try await self.contract.core.v1.namespaces.get(namespace: self.namespace, KubernetesContracts10.Core.V1.Namespaces.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NamespaceSpec? = nil,
        status: Kubernetes.CoreV1NamespaceStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace {
        try await self.contract.core.v1.namespaces.replace(
            namespace: self.namespace,
            KubernetesContracts10.Core.V1.Namespaces.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts10.Core.V1.Namespaces.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts10.Core.V1.Namespaces.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace {
        try await self.contract.core.v1.namespaces.patch(namespace: self.namespace, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1NamespaceDeletion {
        try await self.contract.core.v1.namespaces.delete(
            namespace: self.namespace,
            KubernetesContracts10.Core.V1.Namespaces.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts10.Core.V1.Namespaces.Request.Delete(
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

    public func bindingsReply(
        target: Kubernetes.CoreV1ObjectReference,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Binding> {
        try await self.contract.core.v1.namespaces.bindings(
            namespace: self.namespace,
            KubernetesContracts10.Core.V1.Namespaces.Request.BindingsQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts10.Core.V1.Namespaces.Request.Bindings(target: target, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NamespaceSpec? = nil,
        status: Kubernetes.CoreV1NamespaceStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace> {
        try await self.contract.core.v1.namespaces.replace(
            namespace: self.namespace,
            KubernetesContracts10.Core.V1.Namespaces.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts10.Core.V1.Namespaces.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts10.Core.V1.Namespaces.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace> {
        try await self.contract.core.v1.namespaces.patch(namespace: self.namespace, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1NamespaceDeletion> {
        try await self.contract.core.v1.namespaces.delete(
            namespace: self.namespace,
            KubernetesContracts10.Core.V1.Namespaces.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts10.Core.V1.Namespaces.Request.Delete(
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
