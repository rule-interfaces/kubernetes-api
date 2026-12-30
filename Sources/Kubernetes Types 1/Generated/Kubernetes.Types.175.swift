import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1GlusterfsPersistentVolumeSource: Hashable, Sendable, JSON.Coded {
        public var endpoints: String
        public var path: String
        @Named("endpointsNamespace")
        public var endpointsNamespace: String?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(endpoints: String, path: String, endpointsNamespace: String? = nil, readOnly: Bool? = nil) {
            self.endpoints = endpoints
            self.path = path
            self.endpointsNamespace = endpointsNamespace
            self.readOnly = readOnly
        }
    }
}
