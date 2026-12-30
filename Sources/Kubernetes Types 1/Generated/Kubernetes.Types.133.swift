import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodReadinessGate: Hashable, Sendable, JSON.Coded {
        @Named("conditionType")
        public var conditionType: String

        public init(conditionType: String) {
            self.conditionType = conditionType
        }
    }
}
