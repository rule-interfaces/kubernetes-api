public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationV1TokenReviewSpec: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var audiences: [String]?

        public init(token: String, audiences: [String]? = nil) {
            self.token = token
            self.audiences = audiences
        }
    }
}

extension Kubernetes.AuthenticationV1TokenReviewSpec: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden",
                "audiences": audiences as Any,
            ],
            displayStyle: .struct
        )
    }
}
