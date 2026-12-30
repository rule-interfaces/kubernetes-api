public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1UncountedTerminatedPods: Hashable, Sendable, JSON.Coded {
        public var failed: [String]?
        public var succeeded: [String]?

        public init(failed: [String]? = nil, succeeded: [String]? = nil) {
            self.failed = failed
            self.succeeded = succeeded
        }
    }
}
