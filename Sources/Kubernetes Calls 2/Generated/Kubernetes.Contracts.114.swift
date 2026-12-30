public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Authorization.V1 {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Authorization.V1 {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Authorization.V1.Namespace { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Authorization.V1.Namespace {
    public func localSubjectAccessReviews(
        spec: Kubernetes.AuthorizationV1SubjectAccessReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AuthorizationV1LocalSubjectAccessReview {
        try await self.contract.authorization.v1.namespaces.localSubjectAccessReviews(
            namespace: self.namespace,
            KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviewsQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviews(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func localSubjectAccessReviewsReply(
        spec: Kubernetes.AuthorizationV1SubjectAccessReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthorizationV1LocalSubjectAccessReview> {
        try await self.contract.authorization.v1.namespaces.localSubjectAccessReviews(
            namespace: self.namespace,
            KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviewsQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviews(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
