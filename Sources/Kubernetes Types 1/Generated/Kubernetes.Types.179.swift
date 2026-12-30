import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NFSVolumeSource: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var server: String
        @Named("readOnly")
        public var readOnly: Bool?

        public init(path: String, server: String, readOnly: Bool? = nil) {
            self.path = path
            self.server = server
            self.readOnly = readOnly
        }
    }
}
