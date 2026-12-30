public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ConfigMapProjection: Hashable, Sendable, JSON.Coded {
        public var items: [Kubernetes.CoreV1KeyToPath]?
        public var name: String?
        public var optional: Bool?

        public init(items: [Kubernetes.CoreV1KeyToPath]? = nil, name: String? = nil, optional: Bool? = nil) {
            self.items = items
            self.name = name
            self.optional = optional
        }
    }
}
