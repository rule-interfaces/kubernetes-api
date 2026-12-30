public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1HostPathVolumeSource: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var type: String?

        public init(path: String, type: String? = nil) {
            self.path = path
            self.type = type
        }
    }
}
