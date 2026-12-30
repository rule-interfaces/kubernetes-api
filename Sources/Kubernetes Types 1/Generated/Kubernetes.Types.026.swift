public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationV1TokenRequestStatus: Hashable, Sendable, JSON.Coded {
        @Named("expirationTimestamp")
        public var expirationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var token: String?

        public init(expirationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, token: String? = nil) {
            self.expirationTimestamp = expirationTimestamp
            self.token = token
        }
    }
}

extension Kubernetes.AuthenticationV1TokenRequestStatus: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expirationTimestamp": expirationTimestamp as Any,
                "token": token.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
