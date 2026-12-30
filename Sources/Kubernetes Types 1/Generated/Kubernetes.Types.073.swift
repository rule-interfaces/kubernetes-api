public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1beta1PodCertificateRequestStatus: Hashable, Sendable, JSON.Coded {
        @Named("beginRefreshAt")
        public var beginRefreshAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("certificateChain")
        public var certificateChain: String?
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("notAfter")
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("notBefore")
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            beginRefreshAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            certificateChain: String? = nil,
            conditions: [Kubernetes.MetaV1Condition]? = nil,
            notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.beginRefreshAt = beginRefreshAt
            self.certificateChain = certificateChain
            self.conditions = conditions
            self.notAfter = notAfter
            self.notBefore = notBefore
        }
    }
}
