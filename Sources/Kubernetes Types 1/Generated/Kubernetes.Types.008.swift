public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EventSeries: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        @Named("lastObservedTime")
        public var lastObservedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(count: Int32? = nil, lastObservedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.count = count
            self.lastObservedTime = lastObservedTime
        }
    }
}
