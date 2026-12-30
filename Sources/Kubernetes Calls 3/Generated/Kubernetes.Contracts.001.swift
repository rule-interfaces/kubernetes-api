public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Calls_2
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Autoscaling.V2.Namespace {
    public struct HorizontalPodAutoscaler: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Autoscaling.V2.Namespace {
    public func horizontalPodAutoscaler(_ name: String) -> Kubernetes.Path.Autoscaling.V2.Namespace.HorizontalPodAutoscaler { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Autoscaling.V2.Namespace.HorizontalPodAutoscaler {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV2HorizontalPodAutoscaler {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.AutoscalingV2HorizontalPodAutoscalerSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AutoscalingV2HorizontalPodAutoscalerStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV2HorizontalPodAutoscaler {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV2HorizontalPodAutoscaler {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV2HorizontalPodAutoscalerDeletion {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.Delete(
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
        spec: Kubernetes.AutoscalingV2HorizontalPodAutoscalerSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AutoscalingV2HorizontalPodAutoscalerStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV2HorizontalPodAutoscaler> {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV2HorizontalPodAutoscaler> {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV2HorizontalPodAutoscalerDeletion> {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Request.Delete(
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
