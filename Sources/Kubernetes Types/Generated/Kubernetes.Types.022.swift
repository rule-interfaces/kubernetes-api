import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ReplicationControllerSpec: Hashable, Sendable, JSON.Coded {
        @Named("minReadySeconds")
        public var minReadySeconds: Int32?
        public var replicas: Int32?
        public var selector: [String: String]?
        public var template: Kubernetes.CoreV1PodTemplateSpec?

        @inline(never)
        public init(minReadySeconds: Int32? = nil, replicas: Int32? = nil, selector: [String: String]? = nil, template: Kubernetes.CoreV1PodTemplateSpec? = nil) {
            self.minReadySeconds = minReadySeconds
            self.replicas = replicas
            self.selector = selector
            self.template = template
        }
    }
}
