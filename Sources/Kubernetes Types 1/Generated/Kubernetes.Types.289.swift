import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3TypedLocalObjectReference: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var name: String
        @Named("apiGroup")
        public var apiGroup: String?

        public init(kind: String, name: String, apiGroup: String? = nil) {
            self.kind = kind
            self.name = name
            self.apiGroup = apiGroup
        }
    }
}
