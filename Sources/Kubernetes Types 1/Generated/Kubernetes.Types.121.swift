import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EndpointAddress: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var hostname: String?
        @Named("nodeName")
        public var nodeName: String?
        @Named("targetRef")
        public var targetRef: Kubernetes.CoreV1ObjectReference?

        public init(ip: String, hostname: String? = nil, nodeName: String? = nil, targetRef: Kubernetes.CoreV1ObjectReference? = nil) {
            self.ip = ip
            self.hostname = hostname
            self.nodeName = nodeName
            self.targetRef = targetRef
        }
    }
}
