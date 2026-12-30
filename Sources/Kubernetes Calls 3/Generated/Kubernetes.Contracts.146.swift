public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import JSON
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersion {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersion {
    public var status: Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersion.Status { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersion.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersion {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.status.get(
            name: self.name,
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        metadata: Kubernetes.MetaV1ObjectMeta,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        spec: JSON? = nil,
        status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersion {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.status.replace(
            name: self.name,
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.Replace(metadata: metadata, apiVersion: apiVersion, kind: kind, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersion {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.status.patch(name: self.name, query, request).body
    }

    public func replaceReply(
        metadata: Kubernetes.MetaV1ObjectMeta,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        spec: JSON? = nil,
        status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiserverinternalV1alpha1StorageVersion> {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.status.replace(
            name: self.name,
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.Replace(metadata: metadata, apiVersion: apiVersion, kind: kind, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiserverinternalV1alpha1StorageVersion> {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.status.patch(name: self.name, query, request)
    }
}
