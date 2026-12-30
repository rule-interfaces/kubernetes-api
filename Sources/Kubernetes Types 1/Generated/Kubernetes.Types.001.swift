public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1WatchEvent: Hashable, Sendable, JSON.Coded {
        public var object: JSON
        public var type: String

        public init(object: JSON, type: String) {
            self.object = object
            self.type = type
        }
    }
}
