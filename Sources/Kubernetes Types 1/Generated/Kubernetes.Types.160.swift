import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeFeatures: Hashable, Sendable, JSON.Coded {
        @Named("supplementalGroupsPolicy")
        public var supplementalGroupsPolicy: Bool?

        public init(supplementalGroupsPolicy: Bool? = nil) {
            self.supplementalGroupsPolicy = supplementalGroupsPolicy
        }
    }
}
