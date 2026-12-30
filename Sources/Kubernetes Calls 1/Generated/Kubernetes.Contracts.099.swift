public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct ReplicationController: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public func replicationController(_ name: String) -> Kubernetes.Path.Core.V1.Namespace.ReplicationController { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.ReplicationController {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ReplicationController {
        try await self.contract.core.v1.namespaces.replicationControllers.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.CoreV1ReplicationControllerSpec? = nil,
        status: Kubernetes.CoreV1ReplicationControllerStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ReplicationController {
        try await self.contract.core.v1.namespaces.replicationControllers.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ReplicationController {
        try await self.contract.core.v1.namespaces.replicationControllers.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ReplicationControllerDeletion {
        try await self.contract.core.v1.namespaces.replicationControllers.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.Delete(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1ReplicationControllerSpec? = nil,
        status: Kubernetes.CoreV1ReplicationControllerStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ReplicationController> {
        try await self.contract.core.v1.namespaces.replicationControllers.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ReplicationController> {
        try await self.contract.core.v1.namespaces.replicationControllers.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ReplicationControllerDeletion> {
        try await self.contract.core.v1.namespaces.replicationControllers.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Request.Delete(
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
