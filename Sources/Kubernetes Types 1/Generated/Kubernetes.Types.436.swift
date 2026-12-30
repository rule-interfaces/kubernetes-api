public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ExecAction: Hashable, Sendable, JSON.Coded {
        public var command: [String]?

        public init(command: [String]? = nil) {
            self.command = command
        }
    }
}
