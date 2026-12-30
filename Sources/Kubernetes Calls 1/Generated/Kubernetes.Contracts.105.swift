public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct ServiceAccount: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public func serviceAccount(_ name: String) -> Kubernetes.Path.Core.V1.Namespace.ServiceAccount { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.ServiceAccount {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ServiceAccount {
        try await self.contract.core.v1.namespaces.serviceAccounts.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        automountServiceAccountToken: Bool? = nil,
        imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        secrets: [Kubernetes.CoreV1ObjectReference]? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ServiceAccount {
        try await self.contract.core.v1.namespaces.serviceAccounts.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Replace(
                apiVersion: apiVersion,
                automountServiceAccountToken: automountServiceAccountToken,
                imagePullSecrets: imagePullSecrets,
                kind: kind,
                metadata: metadata,
                secrets: secrets
            )
        ).body
    }

    public func patch(
        _ query: KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ServiceAccount {
        try await self.contract.core.v1.namespaces.serviceAccounts.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ServiceAccount {
        try await self.contract.core.v1.namespaces.serviceAccounts.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Delete(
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

    public func token(
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.AuthenticationV1TokenRequestSpec? = nil,
        status: Kubernetes.AuthenticationV1TokenRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AuthenticationV1TokenRequest {
        try await self.contract.core.v1.namespaces.serviceAccounts.token(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.TokenQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Token(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        automountServiceAccountToken: Bool? = nil,
        imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        secrets: [Kubernetes.CoreV1ObjectReference]? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ServiceAccount> {
        try await self.contract.core.v1.namespaces.serviceAccounts.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Replace(
                apiVersion: apiVersion,
                automountServiceAccountToken: automountServiceAccountToken,
                imagePullSecrets: imagePullSecrets,
                kind: kind,
                metadata: metadata,
                secrets: secrets
            )
        )
    }

    public func patchReply(
        _ query: KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ServiceAccount> {
        try await self.contract.core.v1.namespaces.serviceAccounts.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ServiceAccount> {
        try await self.contract.core.v1.namespaces.serviceAccounts.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Delete(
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

    public func tokenReply(
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.AuthenticationV1TokenRequestSpec? = nil,
        status: Kubernetes.AuthenticationV1TokenRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthenticationV1TokenRequest> {
        try await self.contract.core.v1.namespaces.serviceAccounts.token(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.TokenQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Token(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }
}
