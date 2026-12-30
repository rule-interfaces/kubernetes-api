import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1PriorityClass: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var description: String?
        @Named("globalDefault")
        public var globalDefault: Bool?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("preemptionPolicy")
        public var preemptionPolicy: String?
        public var value: Int32?

        public init(
            apiVersion: String? = nil,
            description: String? = nil,
            globalDefault: Bool? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            preemptionPolicy: String? = nil,
            value: Int32? = nil
        ) {
            self.apiVersion = apiVersion
            self.description = description
            self.globalDefault = globalDefault
            self.kind = kind
            self.metadata = metadata
            self.preemptionPolicy = preemptionPolicy
            self.value = value
        }
    }
}
