public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Authentication.V1 {
    public struct TokenReviews: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Authentication.V1 {
    public var tokenReviews: Kubernetes.Path.Authentication.V1.TokenReviews { .init(contract: contract) }
}

extension Kubernetes.Path.Authentication.V1.TokenReviews {
    public func create(
        spec: Kubernetes.AuthenticationV1TokenReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthenticationV1TokenReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AuthenticationV1TokenReview {
        try await self.contract.authentication.v1.tokenReviews.create(
            KubernetesContracts4.Authentication.V1.TokenReviews.Request.CreateQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authentication.V1.TokenReviews.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func createReply(
        spec: Kubernetes.AuthenticationV1TokenReviewSpec,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        pretty: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AuthenticationV1TokenReviewStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthenticationV1TokenReview> {
        try await self.contract.authentication.v1.tokenReviews.create(
            KubernetesContracts4.Authentication.V1.TokenReviews.Request.CreateQuery(dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation, pretty: pretty),
            KubernetesContracts4.Authentication.V1.TokenReviews.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
