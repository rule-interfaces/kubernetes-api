import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1CSINodeDriverRegistration: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("nodeID")
        public var nodeId: String

        public init(name: String, nodeId: String) {
            self.name = name
            self.nodeId = nodeId
        }
    }
}
