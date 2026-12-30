import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1beta1Mutation: Hashable, Sendable, JSON.Coded {
        @Named("patchType")
        public var patchType: String
        @Named("applyConfiguration")
        public var applyConfiguration: Kubernetes.AdmissionregistrationV1beta1ApplyConfiguration?
        @Named("jsonPatch")
        public var jsonPatch: Kubernetes.AdmissionregistrationV1beta1JSONPatch?

        public init(patchType: String, applyConfiguration: Kubernetes.AdmissionregistrationV1beta1ApplyConfiguration? = nil, jsonPatch: Kubernetes.AdmissionregistrationV1beta1JSONPatch? = nil) {
            self.patchType = patchType
            self.applyConfiguration = applyConfiguration
            self.jsonPatch = jsonPatch
        }
    }
}
