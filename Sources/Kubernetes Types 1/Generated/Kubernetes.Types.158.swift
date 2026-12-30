import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeConfigStatus: Hashable, Sendable, JSON.Coded {
        public var active: Kubernetes.CoreV1NodeConfigSource?
        public var assigned: Kubernetes.CoreV1NodeConfigSource?
        public var error: String?
        @Named("lastKnownGood")
        public var lastKnownGood: Kubernetes.CoreV1NodeConfigSource?

        public init(
            active: Kubernetes.CoreV1NodeConfigSource? = nil,
            assigned: Kubernetes.CoreV1NodeConfigSource? = nil,
            error: String? = nil,
            lastKnownGood: Kubernetes.CoreV1NodeConfigSource? = nil
        ) {
            self.active = active
            self.assigned = assigned
            self.error = error
            self.lastKnownGood = lastKnownGood
        }
    }
}
