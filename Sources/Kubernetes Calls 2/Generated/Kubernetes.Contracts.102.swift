public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apps.V1.Namespace.StatefulSet {
    public struct Scale: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Apps.V1.Namespace.StatefulSet {
    public var scale: Kubernetes.Path.Apps.V1.Namespace.StatefulSet.Scale { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Apps.V1.Namespace.StatefulSet.Scale {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV1Scale {
        try await self.contract.apps.v1.namespaces.statefulSets.scale.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.AutoscalingV1ScaleSpec? = nil,
        status: Kubernetes.AutoscalingV1ScaleStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV1Scale {
        try await self.contract.apps.v1.namespaces.statefulSets.scale.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV1Scale {
        try await self.contract.apps.v1.namespaces.statefulSets.scale.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.AutoscalingV1ScaleSpec? = nil,
        status: Kubernetes.AutoscalingV1ScaleStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV1Scale> {
        try await self.contract.apps.v1.namespaces.statefulSets.scale.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV1Scale> {
        try await self.contract.apps.v1.namespaces.statefulSets.scale.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
