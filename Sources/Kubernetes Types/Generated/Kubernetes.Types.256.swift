import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1beta1CompositePodGroup: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.SchedulingV1beta1CompositePodGroupSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.SchedulingV1beta1CompositePodGroupStatus?

        public init(
            spec: Kubernetes.SchedulingV1beta1CompositePodGroupSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.SchedulingV1beta1CompositePodGroupStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
