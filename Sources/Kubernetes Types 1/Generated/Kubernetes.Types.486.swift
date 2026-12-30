import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2NodeAllocatableOverhead: Hashable, Sendable, JSON.Coded {
        @Named("perContainer")
        public var perContainer: String?
        @Named("perPod")
        public var perPod: String?

        public init(perContainer: String? = nil, perPod: String? = nil) {
            self.perContainer = perContainer
            self.perPod = perPod
        }
    }
}
