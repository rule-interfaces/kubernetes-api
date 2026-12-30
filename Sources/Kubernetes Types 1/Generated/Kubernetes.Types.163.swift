public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeRuntimeHandler: Hashable, Sendable, JSON.Coded {
        public var features: Kubernetes.CoreV1NodeRuntimeHandlerFeatures?
        public var name: String?

        public init(features: Kubernetes.CoreV1NodeRuntimeHandlerFeatures? = nil, name: String? = nil) {
            self.features = features
            self.name = name
        }
    }
}
