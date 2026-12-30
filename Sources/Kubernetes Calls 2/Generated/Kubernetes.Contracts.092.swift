public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import JSON
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apps.V1.Namespace {
    public struct ControllerRevision: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Apps.V1.Namespace {
    public func controllerRevision(_ name: String) -> Kubernetes.Path.Apps.V1.Namespace.ControllerRevision { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Apps.V1.Namespace.ControllerRevision {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1ControllerRevision {
        try await self.contract.apps.v1.namespaces.controllerRevisions.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        data: JSON,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        revision: Int64? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1ControllerRevision {
        try await self.contract.apps.v1.namespaces.controllerRevisions.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Replace(data: data, apiVersion: apiVersion, kind: kind, metadata: metadata, revision: revision)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1ControllerRevision {
        try await self.contract.apps.v1.namespaces.controllerRevisions.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1ControllerRevisionDeletion {
        try await self.contract.apps.v1.namespaces.controllerRevisions.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Delete(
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
        data: JSON,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        revision: Int64? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1ControllerRevision> {
        try await self.contract.apps.v1.namespaces.controllerRevisions.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Replace(data: data, apiVersion: apiVersion, kind: kind, metadata: metadata, revision: revision)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1ControllerRevision> {
        try await self.contract.apps.v1.namespaces.controllerRevisions.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1ControllerRevisionDeletion> {
        try await self.contract.apps.v1.namespaces.controllerRevisions.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Delete(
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
