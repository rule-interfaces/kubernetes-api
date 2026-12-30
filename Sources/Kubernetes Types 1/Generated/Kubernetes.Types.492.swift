public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SleepAction: Hashable, Sendable, JSON.Coded {
        public var seconds: Int64

        public init(seconds: Int64) {
            self.seconds = seconds
        }
    }
}
