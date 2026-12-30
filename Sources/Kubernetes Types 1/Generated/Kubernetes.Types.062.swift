import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1CertificateSigningRequestSpec: Hashable, Sendable, JSON.Coded {
        public var request: IETF.RFC.`4648`.Base64.Bytes
        @Named("signerName")
        public var signerName: String
        public var usages: [String]
        @Named("expirationSeconds")
        public var expirationSeconds: Int32?
        public var extra: [String: [String]]?
        public var groups: [String]?
        public var uid: String?
        public var username: String?

        public init(
            request: IETF.RFC.`4648`.Base64.Bytes,
            signerName: String,
            usages: [String],
            expirationSeconds: Int32? = nil,
            extra: [String: [String]]? = nil,
            groups: [String]? = nil,
            uid: String? = nil,
            username: String? = nil
        ) {
            self.request = request
            self.signerName = signerName
            self.usages = usages
            self.expirationSeconds = expirationSeconds
            self.extra = extra
            self.groups = groups
            self.uid = uid
            self.username = username
        }
    }
}
