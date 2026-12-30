public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1StatefulSetOrdinals: Hashable, Sendable, JSON.Coded {
        public var start: Int32?

        public init(start: Int32? = nil) {
            self.start = start
        }
    }
}
