public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace.ReplicationController {
    public struct Scale: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.ReplicationController {
    public var scale: Kubernetes.Path.Core.V1.Namespace.ReplicationController.Scale { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.ReplicationController.Scale {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV1Scale {
        try await self.contract.core.v1.namespaces.replicationControllers.scale.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Request.GetQuery(pretty: pretty)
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
        try await self.contract.core.v1.namespaces.replicationControllers.scale.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV1Scale {
        try await self.contract.core.v1.namespaces.replicationControllers.scale.patch(namespace: self.namespace, name: self.name, query, request).body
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
        try await self.contract.core.v1.namespaces.replicationControllers.scale.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV1Scale> {
        try await self.contract.core.v1.namespaces.replicationControllers.scale.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
