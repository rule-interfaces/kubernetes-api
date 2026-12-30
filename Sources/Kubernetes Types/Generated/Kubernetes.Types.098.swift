import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1ReplicaSetSpec: Hashable, Sendable, JSON.Coded {
        public var selector: Kubernetes.MetaV1LabelSelector
        @Named("minReadySeconds")
        public var minReadySeconds: Int32?
        public var replicas: Int32?
        public var template: Kubernetes.CoreV1PodTemplateSpec?

        @inline(never)
        public init(selector: Kubernetes.MetaV1LabelSelector, minReadySeconds: Int32? = nil, replicas: Int32? = nil, template: Kubernetes.CoreV1PodTemplateSpec? = nil) {
            self.selector = selector
            self.minReadySeconds = minReadySeconds
            self.replicas = replicas
            self.template = template
        }
    }
}
