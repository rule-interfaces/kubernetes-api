public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Calls_2
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Autoscaling.V2.Namespace.HorizontalPodAutoscaler {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Autoscaling.V2.Namespace.HorizontalPodAutoscaler {
    public var status: Kubernetes.Path.Autoscaling.V2.Namespace.HorizontalPodAutoscaler.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Autoscaling.V2.Namespace.HorizontalPodAutoscaler.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV2HorizontalPodAutoscaler {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.GetQuery(pretty: pretty)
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
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV2HorizontalPodAutoscaler {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.status.patch(namespace: self.namespace, name: self.name, query, request).body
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
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV2HorizontalPodAutoscaler> {
        try await self.contract.autoscaling.v2.namespaces.horizontalPodAutoscalers.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
