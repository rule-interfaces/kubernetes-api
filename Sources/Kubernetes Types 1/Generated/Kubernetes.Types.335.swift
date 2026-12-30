import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1GlusterfsVolumeSource: Hashable, Sendable, JSON.Coded {
        public var endpoints: String
        public var path: String
        @Named("readOnly")
        public var readOnly: Bool?

        public init(endpoints: String, path: String, readOnly: Bool? = nil) {
            self.endpoints = endpoints
            self.path = path
            self.readOnly = readOnly
        }
    }
}
