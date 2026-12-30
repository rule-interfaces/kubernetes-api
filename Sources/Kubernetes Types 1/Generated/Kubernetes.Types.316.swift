import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerRestartRule: Hashable, Sendable, JSON.Coded {
        public var action: String
        @Named("exitCodes")
        public var exitCodes: Kubernetes.CoreV1ContainerRestartRuleOnExitCodes?

        public init(action: String, exitCodes: Kubernetes.CoreV1ContainerRestartRuleOnExitCodes? = nil) {
            self.action = action
            self.exitCodes = exitCodes
        }
    }
}
