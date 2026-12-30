import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1ExemptPriorityLevelConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("lendablePercent")
        public var lendablePercent: Int32?
        @Named("nominalConcurrencyShares")
        public var nominalConcurrencyShares: Int32?

        public init(lendablePercent: Int32? = nil, nominalConcurrencyShares: Int32? = nil) {
            self.lendablePercent = lendablePercent
            self.nominalConcurrencyShares = nominalConcurrencyShares
        }
    }
}
