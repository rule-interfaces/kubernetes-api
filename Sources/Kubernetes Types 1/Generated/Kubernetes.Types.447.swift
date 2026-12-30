public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerStateRunning: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startedAt = startedAt
        }
    }
}
