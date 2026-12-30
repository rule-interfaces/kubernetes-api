import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1AuthorizationOptions: Hashable, Sendable, JSON.Coded {
        @Named("handledDecisionTypes")
        public var handledDecisionTypes: [String]

        public init(handledDecisionTypes: [String]) {
            self.handledDecisionTypes = handledDecisionTypes
        }
    }
}
