public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1LocalObjectReference: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
