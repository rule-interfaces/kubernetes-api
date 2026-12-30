public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1ShardInfo: Hashable, Sendable, JSON.Coded {
        public var selector: String

        public init(selector: String) {
            self.selector = selector
        }
    }
}
