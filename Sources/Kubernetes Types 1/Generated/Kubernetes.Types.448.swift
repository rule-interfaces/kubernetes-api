public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerStateTerminated: Hashable, Sendable, JSON.Coded {
        @Named("exitCode")
        public var exitCode: Int32
        @Named("containerID")
        public var containerId: String?
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?
        public var signal: Int32?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            exitCode: Int32,
            containerId: String? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            reason: String? = nil,
            signal: Int32? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.exitCode = exitCode
            self.containerId = containerId
            self.finishedAt = finishedAt
            self.message = message
            self.reason = reason
            self.signal = signal
            self.startedAt = startedAt
        }
    }
}
