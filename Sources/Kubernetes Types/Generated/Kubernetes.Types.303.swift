import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1LimitedPriorityLevelConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("limitResponse")
        public var limitResponse: Kubernetes.FlowcontrolV1LimitResponse
        @Named("borrowingLimitPercent")
        public var borrowingLimitPercent: Int32?
        @Named("lendablePercent")
        public var lendablePercent: Int32?
        @Named("nominalConcurrencyShares")
        public var nominalConcurrencyShares: Int32?

        public init(limitResponse: Kubernetes.FlowcontrolV1LimitResponse, borrowingLimitPercent: Int32? = nil, lendablePercent: Int32? = nil, nominalConcurrencyShares: Int32? = nil) {
            self.limitResponse = limitResponse
            self.borrowingLimitPercent = borrowingLimitPercent
            self.lendablePercent = lendablePercent
            self.nominalConcurrencyShares = nominalConcurrencyShares
        }
    }
}
