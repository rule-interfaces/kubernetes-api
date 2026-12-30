public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1DeploymentCondition: Hashable, Sendable, JSON.Coded {
        @Named("lastTransitionTime")
        public var lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdateTime")
        public var lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?
        public var status: String?
        public var type: String?

        public init(
            lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            reason: String? = nil,
            status: String? = nil,
            type: String? = nil
        ) {
            self.lastTransitionTime = lastTransitionTime
            self.lastUpdateTime = lastUpdateTime
            self.message = message
            self.reason = reason
            self.status = status
            self.type = type
        }
    }
}
