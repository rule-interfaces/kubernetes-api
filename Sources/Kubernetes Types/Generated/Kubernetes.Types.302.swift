import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1PolicyRulesWithSubjects: Hashable, Sendable, JSON.Coded {
        public var subjects: [Kubernetes.FlowcontrolV1Subject]
        @Named("nonResourceRules")
        public var nonResourceRules: [Kubernetes.FlowcontrolV1NonResourcePolicyRule]?
        @Named("resourceRules")
        public var resourceRules: [Kubernetes.FlowcontrolV1ResourcePolicyRule]?

        public init(
            subjects: [Kubernetes.FlowcontrolV1Subject],
            nonResourceRules: [Kubernetes.FlowcontrolV1NonResourcePolicyRule]? = nil,
            resourceRules: [Kubernetes.FlowcontrolV1ResourcePolicyRule]? = nil
        ) {
            self.subjects = subjects
            self.nonResourceRules = nonResourceRules
            self.resourceRules = resourceRules
        }
    }
}
