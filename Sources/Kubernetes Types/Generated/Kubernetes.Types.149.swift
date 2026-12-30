import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1FlowSchemaSpec: Hashable, Sendable, JSON.Coded {
        @Named("priorityLevelConfiguration")
        public var priorityLevelConfiguration: Kubernetes.FlowcontrolV1PriorityLevelConfigurationReference
        @Named("distinguisherMethod")
        public var distinguisherMethod: Kubernetes.FlowcontrolV1FlowDistinguisherMethod?
        @Named("matchingPrecedence")
        public var matchingPrecedence: Int32?
        public var rules: [Kubernetes.FlowcontrolV1PolicyRulesWithSubjects]?

        public init(
            priorityLevelConfiguration: Kubernetes.FlowcontrolV1PriorityLevelConfigurationReference,
            distinguisherMethod: Kubernetes.FlowcontrolV1FlowDistinguisherMethod? = nil,
            matchingPrecedence: Int32? = nil,
            rules: [Kubernetes.FlowcontrolV1PolicyRulesWithSubjects]? = nil
        ) {
            self.priorityLevelConfiguration = priorityLevelConfiguration
            self.distinguisherMethod = distinguisherMethod
            self.matchingPrecedence = matchingPrecedence
            self.rules = rules
        }
    }
}
