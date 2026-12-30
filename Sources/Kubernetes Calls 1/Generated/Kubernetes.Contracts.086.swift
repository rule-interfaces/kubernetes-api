public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace.PersistentVolumeClaim {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace.PersistentVolumeClaim {
    public var status: Kubernetes.Path.Core.V1.Namespace.PersistentVolumeClaim.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.PersistentVolumeClaim.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolumeClaim {
        try await self.contract.core.v1.namespaces.persistentVolumeClaims.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.CoreV1PersistentVolumeClaimSpec? = nil,
        status: Kubernetes.CoreV1PersistentVolumeClaimStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolumeClaim {
        try await self.contract.core.v1.namespaces.persistentVolumeClaims.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolumeClaim {
        try await self.contract.core.v1.namespaces.persistentVolumeClaims.status.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1PersistentVolumeClaimSpec? = nil,
        status: Kubernetes.CoreV1PersistentVolumeClaimStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1PersistentVolumeClaim> {
        try await self.contract.core.v1.namespaces.persistentVolumeClaims.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1PersistentVolumeClaim> {
        try await self.contract.core.v1.namespaces.persistentVolumeClaims.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
