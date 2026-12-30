import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerImage: Hashable, Sendable, JSON.Coded {
        public var names: [String]?
        @Named("sizeBytes")
        public var sizeBytes: Int64?

        public init(names: [String]? = nil, sizeBytes: Int64? = nil) {
            self.names = names
            self.sizeBytes = sizeBytes
        }
    }
}
