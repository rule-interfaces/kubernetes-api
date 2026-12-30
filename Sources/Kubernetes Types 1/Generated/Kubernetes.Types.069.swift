import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1beta1ClusterTrustBundleSpec: Hashable, Sendable, JSON.Coded {
        @Named("trustBundle")
        public var trustBundle: String
        @Named("signerName")
        public var signerName: String?

        public init(trustBundle: String, signerName: String? = nil) {
            self.trustBundle = trustBundle
            self.signerName = signerName
        }
    }
}
