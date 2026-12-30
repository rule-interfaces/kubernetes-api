public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1CertificateSigningRequestCondition: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        @Named("lastTransitionTime")
        public var lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdateTime")
        public var lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?

        public init(
            status: String,
            type: String,
            lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            reason: String? = nil
        ) {
            self.status = status
            self.type = type
            self.lastTransitionTime = lastTransitionTime
            self.lastUpdateTime = lastUpdateTime
            self.message = message
            self.reason = reason
        }
    }
}
