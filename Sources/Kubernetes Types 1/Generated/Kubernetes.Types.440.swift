public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerRestartRuleOnExitCodes: Hashable, Sendable, JSON.Coded {
        public var `operator`: String
        public var values: [Int32]?

        public init(operator: String, values: [Int32]? = nil) {
            self.`operator` = `operator`
            self.values = values
        }
    }
}
