public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Authorization.V1 {
    public struct SelfSubjectAccessReviews: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Authorization.V1 {
    public var selfSubjectAccessReviews: Kubernetes.Path.Authorization.V1.SelfSubjectAccessReviews { .init(contract: contract) }
}

extension Kubernetes.Path.Authorization.V1.SelfSubjectAccessReviews {
    public func create(
        spec: Kubernetes.AuthorizationV1SelfSubjectAccessReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AuthorizationV1SelfSubjectAccessReview {
        try await self.contract.authorization.v1.selfSubjectAccessReviews.create(
            KubernetesContracts4.Authorization.V1.SelfSubjectAccessReviews.Request.CreateQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authorization.V1.SelfSubjectAccessReviews.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func createReply(
        spec: Kubernetes.AuthorizationV1SelfSubjectAccessReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthorizationV1SelfSubjectAccessReview> {
        try await self.contract.authorization.v1.selfSubjectAccessReviews.create(
            KubernetesContracts4.Authorization.V1.SelfSubjectAccessReviews.Request.CreateQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authorization.V1.SelfSubjectAccessReviews.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
