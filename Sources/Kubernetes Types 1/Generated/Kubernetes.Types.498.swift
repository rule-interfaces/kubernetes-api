import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodCertificateProjection: Hashable, Sendable, JSON.Coded {
        @Named("keyType")
        public var keyType: String
        @Named("signerName")
        public var signerName: String
        @Named("certificateChainPath")
        public var certificateChainPath: String?
        @Named("credentialBundlePath")
        public var credentialBundlePath: String?
        @Named("keyPath")
        public var keyPath: String?
        @Named("maxExpirationSeconds")
        public var maxExpirationSeconds: Int32?
        public var user: Int64?
        @Named("userAnnotations")
        public var userAnnotations: [String: String]?

        public init(
            keyType: String,
            signerName: String,
            certificateChainPath: String? = nil,
            credentialBundlePath: String? = nil,
            keyPath: String? = nil,
            maxExpirationSeconds: Int32? = nil,
            user: Int64? = nil,
            userAnnotations: [String: String]? = nil
        ) {
            self.keyType = keyType
            self.signerName = signerName
            self.certificateChainPath = certificateChainPath
            self.credentialBundlePath = credentialBundlePath
            self.keyPath = keyPath
            self.maxExpirationSeconds = maxExpirationSeconds
            self.user = user
            self.userAnnotations = userAnnotations
        }
    }
}
