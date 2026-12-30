import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1SelfSubjectAccessReviewSpec: Hashable, Sendable, JSON.Coded {
        @Named("authorizationOptions")
        public var authorizationOptions: Kubernetes.AuthorizationV1AuthorizationOptions?
        @Named("nonResourceAttributes")
        public var nonResourceAttributes: Kubernetes.AuthorizationV1NonResourceAttributes?
        @Named("resourceAttributes")
        public var resourceAttributes: Kubernetes.AuthorizationV1ResourceAttributes?

        public init(
            authorizationOptions: Kubernetes.AuthorizationV1AuthorizationOptions? = nil,
            nonResourceAttributes: Kubernetes.AuthorizationV1NonResourceAttributes? = nil,
            resourceAttributes: Kubernetes.AuthorizationV1ResourceAttributes? = nil
        ) {
            self.authorizationOptions = authorizationOptions
            self.nonResourceAttributes = nonResourceAttributes
            self.resourceAttributes = resourceAttributes
        }
    }
}
