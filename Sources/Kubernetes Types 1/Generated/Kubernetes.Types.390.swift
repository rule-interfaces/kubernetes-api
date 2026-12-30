import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1SuccessPolicyRule: Hashable, Sendable, JSON.Coded {
        @Named("succeededCount")
        public var succeededCount: Int32?
        @Named("succeededIndexes")
        public var succeededIndexes: String?

        public init(succeededCount: Int32? = nil, succeededIndexes: String? = nil) {
            self.succeededCount = succeededCount
            self.succeededIndexes = succeededIndexes
        }
    }
}
