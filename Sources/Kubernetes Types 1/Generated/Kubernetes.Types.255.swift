public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1ResponderStatus: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("completionTime")
        public var completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expectedCompletionTime")
        public var expectedCompletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("heartbeatTime")
        public var heartbeatTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expectedCompletionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            heartbeatTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.completionTime = completionTime
            self.expectedCompletionTime = expectedCompletionTime
            self.heartbeatTime = heartbeatTime
            self.message = message
            self.startTime = startTime
        }
    }
}
