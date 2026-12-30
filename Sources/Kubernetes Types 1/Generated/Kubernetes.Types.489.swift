import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1FileKeySelector: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var path: String
        @Named("volumeName")
        public var volumeName: String
        public var optional: Bool?

        public init(key: String, path: String, volumeName: String, optional: Bool? = nil) {
            self.key = key
            self.path = path
            self.volumeName = volumeName
            self.optional = optional
        }
    }
}
