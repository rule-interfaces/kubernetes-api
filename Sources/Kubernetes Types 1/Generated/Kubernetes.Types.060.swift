public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1JobStatus: Hashable, Sendable, JSON.Coded {
        public var active: Int32?
        @Named("completedIndexes")
        public var completedIndexes: String?
        @Named("completionTime")
        public var completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var conditions: [Kubernetes.BatchV1JobCondition]?
        public var failed: Int32?
        @Named("failedIndexes")
        public var failedIndexes: String?
        public var ready: Int32?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var succeeded: Int32?
        public var terminating: Int32?
        @Named("uncountedTerminatedPods")
        public var uncountedTerminatedPods: Kubernetes.BatchV1UncountedTerminatedPods?

        public init(
            active: Int32? = nil,
            completedIndexes: String? = nil,
            completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            conditions: [Kubernetes.BatchV1JobCondition]? = nil,
            failed: Int32? = nil,
            failedIndexes: String? = nil,
            ready: Int32? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            succeeded: Int32? = nil,
            terminating: Int32? = nil,
            uncountedTerminatedPods: Kubernetes.BatchV1UncountedTerminatedPods? = nil
        ) {
            self.active = active
            self.completedIndexes = completedIndexes
            self.completionTime = completionTime
            self.conditions = conditions
            self.failed = failed
            self.failedIndexes = failedIndexes
            self.ready = ready
            self.startTime = startTime
            self.succeeded = succeeded
            self.terminating = terminating
            self.uncountedTerminatedPods = uncountedTerminatedPods
        }
    }
}
