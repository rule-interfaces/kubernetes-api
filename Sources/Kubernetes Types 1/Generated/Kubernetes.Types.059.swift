public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1CronJobStatus: Hashable, Sendable, JSON.Coded {
        public var active: [Kubernetes.CoreV1ObjectReference]?
        @Named("lastScheduleTime")
        public var lastScheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastSuccessfulTime")
        public var lastSuccessfulTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            active: [Kubernetes.CoreV1ObjectReference]? = nil,
            lastScheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSuccessfulTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.active = active
            self.lastScheduleTime = lastScheduleTime
            self.lastSuccessfulTime = lastSuccessfulTime
        }
    }
}
