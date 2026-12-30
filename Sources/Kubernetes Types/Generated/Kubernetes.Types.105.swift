import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1SubjectAccessReviewSpec: Hashable, Sendable, JSON.Coded {
        @Named("authorizationOptions")
        public var authorizationOptions: Kubernetes.AuthorizationV1AuthorizationOptions?
        public var extra: [String: [String]]?
        public var groups: [String]?
        @Named("nonResourceAttributes")
        public var nonResourceAttributes: Kubernetes.AuthorizationV1NonResourceAttributes?
        @Named("resourceAttributes")
        public var resourceAttributes: Kubernetes.AuthorizationV1ResourceAttributes?
        public var uid: String?
        public var user: String?

        public init(
            authorizationOptions: Kubernetes.AuthorizationV1AuthorizationOptions? = nil,
            extra: [String: [String]]? = nil,
            groups: [String]? = nil,
            nonResourceAttributes: Kubernetes.AuthorizationV1NonResourceAttributes? = nil,
            resourceAttributes: Kubernetes.AuthorizationV1ResourceAttributes? = nil,
            uid: String? = nil,
            user: String? = nil
        ) {
            self.authorizationOptions = authorizationOptions
            self.extra = extra
            self.groups = groups
            self.nonResourceAttributes = nonResourceAttributes
            self.resourceAttributes = resourceAttributes
            self.uid = uid
            self.user = user
        }
    }
}
