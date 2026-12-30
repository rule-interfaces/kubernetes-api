public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct Pod: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public func pod(_ name: String) -> Kubernetes.Path.Core.V1.Namespace.Pod { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Pod {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Pod {
        try await self.contract.core.v1.namespaces.pods.get(namespace: self.namespace, name: self.name, KubernetesContracts1.Core.V1.Namespaces.Pods.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1PodSpec? = nil,
        status: Kubernetes.CoreV1PodStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Pod {
        try await self.contract.core.v1.namespaces.pods.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Pod {
        try await self.contract.core.v1.namespaces.pods.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Pod {
        try await self.contract.core.v1.namespaces.pods.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Delete(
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

    public func binding(
        target: Kubernetes.CoreV1ObjectReference,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Binding {
        try await self.contract.core.v1.namespaces.pods.binding(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.BindingQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Binding(target: target, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func eviction(
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        deleteOptions: Kubernetes.MetaV1DeleteOptions? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.PolicyV1Eviction {
        try await self.contract.core.v1.namespaces.pods.eviction(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.EvictionQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Eviction(apiVersion: apiVersion, deleteOptions: deleteOptions, kind: kind, metadata: metadata)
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
        spec: Kubernetes.CoreV1PodSpec? = nil,
        status: Kubernetes.CoreV1PodStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Pod> {
        try await self.contract.core.v1.namespaces.pods.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Pod> {
        try await self.contract.core.v1.namespaces.pods.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Pod> {
        try await self.contract.core.v1.namespaces.pods.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Delete(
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

    public func bindingReply(
        target: Kubernetes.CoreV1ObjectReference,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Binding> {
        try await self.contract.core.v1.namespaces.pods.binding(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.BindingQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Binding(target: target, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }

    public func evictionReply(
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        deleteOptions: Kubernetes.MetaV1DeleteOptions? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.PolicyV1Eviction> {
        try await self.contract.core.v1.namespaces.pods.eviction(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.EvictionQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Pods.Request.Eviction(apiVersion: apiVersion, deleteOptions: deleteOptions, kind: kind, metadata: metadata)
        )
    }
}
