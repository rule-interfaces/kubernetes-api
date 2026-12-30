public import HTTP
public import HTTP_Router_Reply
import Kubernetes_Contracts_10
import Kubernetes_Contracts_2
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct Finalize: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public var finalize: Kubernetes.Path.Core.V1.Namespace.Finalize { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Core.V1.Namespace.Finalize {
    public func replace(
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NamespaceSpec? = nil,
        status: Kubernetes.CoreV1NamespaceStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace {
        try await self.contract.core.v1.namespaces.finalize.replace(
            namespace: self.namespace,
            KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.ReplaceQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func replaceReply(
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NamespaceSpec? = nil,
        status: Kubernetes.CoreV1NamespaceStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace> {
        try await self.contract.core.v1.namespaces.finalize.replace(
            namespace: self.namespace,
            KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.ReplaceQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }
}
