public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1CertificateSigningRequestStatus: Hashable, Sendable, JSON.Coded {
        public var certificate: IETF.RFC.`4648`.Base64.Bytes?
        public var conditions: [Kubernetes.CertificatesV1CertificateSigningRequestCondition]?

        public init(certificate: IETF.RFC.`4648`.Base64.Bytes? = nil, conditions: [Kubernetes.CertificatesV1CertificateSigningRequestCondition]? = nil) {
            self.certificate = certificate
            self.conditions = conditions
        }
    }
}
