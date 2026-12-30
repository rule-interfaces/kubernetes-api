public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apps.V1.Namespace {
    public struct DaemonSet: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Apps.V1.Namespace {
    public func daemonSet(_ name: String) -> Kubernetes.Path.Apps.V1.Namespace.DaemonSet { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Apps.V1.Namespace.DaemonSet {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1DaemonSet {
        try await self.contract.apps.v1.namespaces.daemonSets.get(namespace: self.namespace, name: self.name, KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.AppsV1DaemonSetSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1DaemonSetStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1DaemonSet {
        try await self.contract.apps.v1.namespaces.daemonSets.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1DaemonSet {
        try await self.contract.apps.v1.namespaces.daemonSets.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1DaemonSetDeletion {
        try await self.contract.apps.v1.namespaces.daemonSets.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.Delete(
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
        spec: Kubernetes.AppsV1DaemonSetSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1DaemonSetStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1DaemonSet> {
        try await self.contract.apps.v1.namespaces.daemonSets.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1DaemonSet> {
        try await self.contract.apps.v1.namespaces.daemonSets.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1DaemonSetDeletion> {
        try await self.contract.apps.v1.namespaces.daemonSets.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Request.Delete(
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
