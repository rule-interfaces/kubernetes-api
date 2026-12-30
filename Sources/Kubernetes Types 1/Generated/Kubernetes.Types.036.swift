import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1ValidatingAdmissionPolicyStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        @Named("typeChecking")
        public var typeChecking: Kubernetes.AdmissionregistrationV1TypeChecking?

        public init(conditions: [Kubernetes.MetaV1Condition]? = nil, observedGeneration: Int64? = nil, typeChecking: Kubernetes.AdmissionregistrationV1TypeChecking? = nil) {
            self.conditions = conditions
            self.observedGeneration = observedGeneration
            self.typeChecking = typeChecking
        }
    }
}
