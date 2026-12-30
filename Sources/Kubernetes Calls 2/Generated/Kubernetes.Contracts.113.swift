public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Authorization.V1 {
    public struct SubjectAccessReviews: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Authorization.V1 {
    public var subjectAccessReviews: Kubernetes.Path.Authorization.V1.SubjectAccessReviews { .init(contract: contract) }
}

extension Kubernetes.Path.Authorization.V1.SubjectAccessReviews {
    public func create(
        spec: Kubernetes.AuthorizationV1SubjectAccessReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AuthorizationV1SubjectAccessReview {
        try await self.contract.authorization.v1.subjectAccessReviews.create(
            KubernetesContracts4.Authorization.V1.SubjectAccessReviews.Request.CreateQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authorization.V1.SubjectAccessReviews.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func createReply(
        spec: Kubernetes.AuthorizationV1SubjectAccessReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthorizationV1SubjectAccessReview> {
        try await self.contract.authorization.v1.subjectAccessReviews.create(
            KubernetesContracts4.Authorization.V1.SubjectAccessReviews.Request.CreateQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authorization.V1.SubjectAccessReviews.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
