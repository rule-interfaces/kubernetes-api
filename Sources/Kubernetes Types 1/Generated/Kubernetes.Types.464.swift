import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1PodFailurePolicyOnExitCodesRequirement: Hashable, Sendable, JSON.Coded {
        public var `operator`: String
        public var values: [Int32]
        @Named("containerName")
        public var containerName: String?

        public init(operator: String, values: [Int32], containerName: String? = nil) {
            self.`operator` = `operator`
            self.values = values
            self.containerName = containerName
        }
    }
}
