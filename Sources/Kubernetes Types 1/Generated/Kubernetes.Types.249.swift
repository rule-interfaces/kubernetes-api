public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1PriorityLevelConfigurationCondition: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("lastTransitionTime")
        public var lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?
        public var status: String?

        public init(type: String, lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, message: String? = nil, reason: String? = nil, status: String? = nil) {
            self.type = type
            self.lastTransitionTime = lastTransitionTime
            self.message = message
            self.reason = reason
            self.status = status
        }
    }
}
