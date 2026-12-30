public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1VolumeNodeResources: Hashable, Sendable, JSON.Coded {
        public var count: Int32?

        public init(count: Int32? = nil) {
            self.count = count
        }
    }
}
