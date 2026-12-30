import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationV1SelfSubjectReviewStatus: Hashable, Sendable, JSON.Coded {
        @Named("userInfo")
        public var userInfo: Kubernetes.AuthenticationV1UserInfo?

        public init(userInfo: Kubernetes.AuthenticationV1UserInfo? = nil) {
            self.userInfo = userInfo
        }
    }
}
